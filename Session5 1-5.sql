create database session5;
use session5;
-- Bài 1
create table products(
product_id int primary key,
product_name varchar(255) not null,
price decimal(10,2) not null,
stock int not null,
status enum('active','inactive')
);
insert into products 
	values(1,'Dien Thoai',1000000.5,6,'active'),
		  (2,'Laptop',2000000,6,'inactive'),
          (3,'Chuot',500000,2,'active'),
          (4,'Ban Phim',700000,3,'inactive');
select * from products;

select * from products
where price > 1000000;

select * from products 
where status ='active'
order by price asc;

-- Bài 2:
create table customers (
customer_id int primary key,
full_name varchar(255) not null,
email varchar(255) not null,
city varchar(255) not null,
status enum('active','inactive')
);
insert into customers 
values(1,'Vu','Vu@gmail.com','Ha Noi','active'),
		(2,'Duc','Duc@gmail.com','Ha Noi','inactive'),
        (3,'Huy','Huy@gmail.com','HCM','active'),
        (4,'Huy','Hoang@gmail.com','Ha Noi','inactive'),
        (5,'Hoang','Anh@gmail.com','HCM','active');

select * from customers;

select * from customers 
where city ='HCM';

select * from customers 
where city ='Ha Noi';

select * from customers 
order by full_name ASC;

-- Bài 3
create table orders(
order_id  INT primary key,
customer_id int not null,
total_amount decimal(10,2) not null,
order_date date not null,
status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders 
VALUES
(1, 101, 6500000, '2024-01-05', 'completed'),
(2, 102, 5500000, '2024-01-10', 'pending'),
(3, 103, 500000,  '2024-02-01', 'cancelled'),
(4, 101, 5200000, '2024-02-15', 'completed'),
(5, 104, 1800000, '2024-03-01', 'pending'),
(6, 105, 950000,  '2024-03-10', 'completed'),
(7, 106, 400000,  '2024-03-20', 'cancelled');

select * from orders 
where status ='completed';

select * from orders 
where total_amount >5000000;

select * from orders
order by order_date desc
limit 5;

select * from orders 
where status ='completed'
order by total_amount desc;

-- Bài 4:
alter table products 
add sold_quantity int;

update products
set sold_quantity=5
where product_id =1;

update products
set sold_quantity=8
where product_id =2;

update products
set sold_quantity=4
where product_id =3;

update products
set sold_quantity=8
where product_id =4;

update products
set sold_quantity=10
where product_id =5;

INSERT INTO products
VALUES
(5,'Tai Nghe',800000,10,'active',3),
(6,'Man Hinh',3500000,5,'active',2),
(7,'Chuot Khong Day',600000,8,'active',4),
(8,'Ban Phim Co',1200000,6,'inactive',1),
(9,'USB 32GB',300000,20,'active',10),
(10,'OCung SSD',2500000,7,'active',5),
(11,'Webcam',900000,9,'inactive',2),
(12,'Loa Bluetooth',1500000,4,'active',3),
(13,'Sac Du Phong',700000,12,'active',6),
(14,'Router Wifi',1800000,5,'inactive',1),
(15,'May In',4200000,3,'active',0);

select * from products 
order by sold_quantity desc
limit 10;

select * from products
order by sold_quantity desc
limit 5 offset 10;

select * from products
where price <2000000
order by sold_quantity desc;

-- Bài 5
select * from products
limit 5 offset 0;

select * from products
limit 5 offset 5;

select * from products
limit 5 offset 10;

