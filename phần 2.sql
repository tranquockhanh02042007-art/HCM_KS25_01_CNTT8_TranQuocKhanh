
Create database SalesManagement;
Use SalesManagement;
Create table products (
	ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Manufacturer VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);


Create table Customer (
     CustomerID INT PRIMARY KEY,
     FullName VARCHAR(100),
     Email VARCHAR(100),
     Phone VARCHAR(20),
     Address VARCHAR(200)
);


Create table Orders (
OrderID INT PRIMARY KEY,
OrderDate DATE,
TotalAmount DECIMAL(12,2),
CustomerID INT ,

FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


Create table Order_Detail (
OrderID INT,
ProductID INT,
Quanlity INT,
PriceAtTime DECIMAL(10,2),
PRIMARY KEY (OrderID, ProductID),
FOREIGN KEY (OrderID) REFERENCES Orders (OrderID),
FOREIGN KEY (ProductID) REFERENCES products (ProductID)
);

alter table Orders
add Note VARCHAR(255);

DROP table Order_Detail ;
Drop table Orders

INSERT INTO [Order] (OrderID, OrderDate, TotalAmount, CustomerID) VALUES