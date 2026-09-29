/*Question 1: Library Management System
A. Theory:
Explain how DDL, DML, and integrity constraints work together in a database application. Explain the difference between ALTER and RENAME, and describe how WHERE is used with DML queries.
B. Practical:
Create a simple Library Management System using Book and Member tables.
1. Create both tables with suitable attributes.
2. Apply Primary Key, Foreign Key, NOT NULL, UNIQUE, and DEFAULT constraints.
3. Insert at least 5 books and 3 members.
4. Display books belonging to a particular category.
5. Update the availability status of a book.
6. Delete a book based on its ID.
7. Add a new column to the Book table using ALTER.
8. Rename the Book table using RENAME.
9. Display the records after performing the operations.*/
create database library;
use library;
CREATE TABLE Member(
    Member_ID int primary key,
    Name VARCHAR(50) NOT NULL,
    Phone VARCHAR(15) unique
);

CREATE TABLE Books(
    Book_ID INT primary key,
    Book_Name VARCHAR(50) not null,
    Category VARCHAR(30),
    Availability VARCHAR(10) DEFAULT 'Yes',
    Member_ID INT,
    foreign key(Member_ID) REFERENCES Member(Member_ID)
);

INSERT INTO Member VALUES
(1,'Varun','9876543210'),
(2,'Rahul','9876543211'),
(3,'Aman','9876543212');

INSERT INTO Books VALUES
(101,'Alchemist','fiction','Yes',1),
(102,'Wings','fantasy','Yes',2),
(103,'Clean Code','programming','No',3),
(104,'Harry Potter','fantasy','Yes',NULL),
(105,'DBMS','database','Yes',NULL);

SELECT * FROM Books
WHERE Category='programming';

UPDATE Books
SET Availability='No'
WHERE Book_ID=101;

DELETE FROM Books
WHERE Book_ID=104;

ALTER TABLE Books
ADD Publisher VARCHAR(50);
RENAME table Books TO LibraryBook;

SELECT * FROM Member;
SELECT * FROM LibraryBook;



