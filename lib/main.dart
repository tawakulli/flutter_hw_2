import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  final List products = [
    {
      "name": "iPhone",
      "description": "iPhone is the stylist phone ever",
      "price": 1000,
      "color": Colors.pink
    },
    {
      "name": "pixel 1",
      "description": "Pixel is the most featureful phone ever",
      "price": 0,
      "color": Colors.blue
    },
    {
      "name": "laptop",
      "description": "Laptop is most productive development tool",
      "price": 2000,
      "color": Colors.green
    },
    {
      "name": "tablet",
      "description": "Tablet is the most useful device ever for meeting",
      "price": 1500,
      "color": Colors.amber
    },
    {
      "name": "pen drive",
      "description": "iPhone is the stylist phone ever",
      "price": 100,
      "color": Colors.red
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Product Listing')),
        body: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return Card(
              child: ListTile(
                leading: Container(
                  width: 100,
                  color: product['color'],
                  alignment: Alignment.center,
                  child: Text(product['name'],
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                ),
                title: Text(product['name'],
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    '${product['description']}\nPrice: ${product['price']}'),
              ),
            );
          },
        ),
      ),
    );
  }
}
