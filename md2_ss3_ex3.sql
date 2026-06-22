USE md2_ss03_mysql;
CREATE TABLE orders (
order_id VARCHAR(10) NOT NULL,
order_date DATE NOT NULL,
customer VARCHAR(100) NOT NULL,
PRIMARY KEY (order_id)
);
CREATE TABLE products(
product_id VARCHAR(10) NOT NULL,
product_name VARCHAR(100) NOT NULL,
price DECIMAL(10,2) NOT NULL,
PRIMARY KEY (product_id)
);
CREATE TABLE order_items(
order_id VARCHAR(10) NOT NULL,
product_id VARCHAR(10) NOT NULL,
quantity VARCHAR(10) NOT NULL,
PRIMARY KEY  (order_id, product_id),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)

);
