CREATE DATABASE StudentBookingSystem;
USE StudentBookingSystem;

-- Users Table
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE
);

-- Rooms Table
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_type VARCHAR(50),
    price DECIMAL(10,2),
    availability BOOLEAN
);

-- Bookings Table
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    room_id INT,
    booking_date DATE,
    check_in DATE,
    check_out DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

-- Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_mode VARCHAR(50),
    payment_status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

-- Insert Users
INSERT INTO Users(full_name,email,phone,city,registration_date) VALUES
('Jai Singh','jai@gmail.com','9876543210','Chennai','2026-01-10'),
('Rahul Kumar','rahul@gmail.com','9876543211','Delhi','2026-01-11'),
('Aman Verma','aman@gmail.com','9876543212','Mumbai','2026-01-12'),
('Sneha Roy','sneha@gmail.com','9876543213','Kolkata','2026-01-13'),
('Priya Sharma','priya@gmail.com','9876543214','Bangalore','2026-01-14');

-- Insert Rooms
INSERT INTO Rooms(room_type,price,availability) VALUES
('Single',1500,TRUE),
('Double',2500,TRUE),
('Deluxe',4000,TRUE),
('Suite',7000,FALSE),
('Standard',1800,TRUE);

-- Insert Bookings
INSERT INTO Bookings(user_id,room_id,booking_date,check_in,check_out,total_amount) VALUES
(1,2,'2026-02-01','2026-02-10','2026-02-12',5000),
(2,3,'2026-02-02','2026-02-11','2026-02-14',12000),
(3,1,'2026-02-03','2026-02-15','2026-02-16',1500),
(4,5,'2026-02-04','2026-02-18','2026-02-20',3600),
(5,2,'2026-02-05','2026-02-22','2026-02-24',5000);

-- Insert Payments
INSERT INTO Payments(booking_id,payment_mode,payment_status,payment_date) VALUES
(1,'UPI','Completed','2026-02-01'),
(2,'Card','Completed','2026-02-02'),
(3,'Cash','Pending','2026-02-03'),
(4,'Net Banking','Completed','2026-02-04'),
(5,'UPI','Completed','2026-02-05');

-- SELECT Queries
SELECT * FROM Users;
SELECT * FROM Rooms;
SELECT * FROM Bookings;
SELECT * FROM Payments;

-- WHERE Clause
SELECT * FROM Users WHERE city='Chennai';
SELECT * FROM Rooms WHERE price > 2000;

-- ORDER BY
SELECT * FROM Users ORDER BY full_name ASC;
SELECT * FROM Rooms ORDER BY price DESC;

-- UPDATE
UPDATE Users SET city='Hyderabad' WHERE user_id=3;
UPDATE Rooms SET availability=FALSE WHERE room_id=1;

-- DELETE
DELETE FROM Payments WHERE payment_status='Pending';

-- Aggregate Functions
SELECT COUNT(*) AS total_users FROM Users;
SELECT AVG(price) AS average_price FROM Rooms;
SELECT MAX(price) AS highest_price FROM Rooms;
SELECT MIN(price) AS lowest_price FROM Rooms;
SELECT SUM(total_amount) AS total_revenue FROM Bookings;

-- GROUP BY
SELECT city, COUNT(*) FROM Users GROUP BY city;
SELECT payment_mode, COUNT(*) FROM Payments GROUP BY payment_mode;

-- INNER JOIN
SELECT Users.full_name, Rooms.room_type, Bookings.total_amount
FROM Users
INNER JOIN Bookings ON Users.user_id = Bookings.user_id
INNER JOIN Rooms ON Rooms.room_id = Bookings.room_id;

-- LEFT JOIN
SELECT Users.full_name, Bookings.booking_id
FROM Users
LEFT JOIN Bookings ON Users.user_id = Bookings.user_id;

-- RIGHT JOIN
SELECT Rooms.room_type, Bookings.booking_id
FROM Rooms
RIGHT JOIN Bookings ON Rooms.room_id = Bookings.room_id;

-- Subquery
SELECT full_name FROM Users
WHERE user_id IN (
    SELECT user_id FROM Bookings WHERE total_amount > 4000
);

-- LIKE
SELECT * FROM Users WHERE full_name LIKE 'J%';

-- BETWEEN
SELECT * FROM Rooms WHERE price BETWEEN 1500 AND 5000;

-- DISTINCT
SELECT DISTINCT city FROM Users;

-- LIMIT
SELECT * FROM Users LIMIT 3;

-- HAVING
SELECT city, COUNT(*) AS total
FROM Users
GROUP BY city
HAVING total > 0;

-- VIEW
CREATE VIEW BookingSummary AS
SELECT Users.full_name, Rooms.room_type, Bookings.total_amount
FROM Users
JOIN Bookings ON Users.user_id = Bookings.user_id
JOIN Rooms ON Rooms.room_id = Bookings.room_id;

SELECT * FROM BookingSummary;

-- INDEX
CREATE INDEX idx_email ON Users(email);

-- ALTER TABLE
ALTER TABLE Users ADD gender VARCHAR(10);

-- DROP COLUMN
ALTER TABLE Users DROP COLUMN gender;

-- TRANSACTION
START TRANSACTION;
UPDATE Rooms SET price = 3000 WHERE room_id = 2;
ROLLBACK;

START TRANSACTION;
UPDATE Rooms SET price = 3000 WHERE room_id = 2;
COMMIT;

-- Stored Procedure
DELIMITER //
CREATE PROCEDURE GetAllUsers()
BEGIN
    SELECT * FROM Users;
END //
DELIMITER ;

CALL GetAllUsers();

-- Trigger
DELIMITER //
CREATE TRIGGER before_booking_insert
BEFORE INSERT ON Bookings
FOR EACH ROW
BEGIN
    SET NEW.total_amount = NEW.total_amount;
END //
DELIMITER ;

SHOW TABLES;
DESC Users;
DESC Rooms;
DESC Bookings;
DESC Payments;