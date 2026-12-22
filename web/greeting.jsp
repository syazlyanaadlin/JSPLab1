<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
 <title>JSP Lab 1 - Greeting</title>
</head>
<body>
 <h2>Welcome to JSP Lab 1</h2>
 <%-- Displaying current server dat e and time using a JSP expression --%>
 <p>Current Server Date &amp; Time: <strong><%= new Date() %></strong></p>
 <hr>
 <%-- Simple HTML form submitting back to the same page --%>
 <form action="greeting.jsp" method="POST">
 <label for="username">Enter your name:</label>
 <input type="text" id="username" name="username" required>
 <input type="submit" value="Greet Me">
 </form>
 <%
 // Java scriptlet to process the form input
 String name = request.getParameter("username");
 if (name != null && !name.trim().isEmpty()) {
 %>
 <h3>Hello, <%= name %>! Welcome to JavaServer Pages.</h3>
 <%
 }
 %>
</body>
</html>