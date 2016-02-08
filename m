From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem when creating a user in MariaDB
Date: Mon, 08 Feb 2016 23:05:56 +0000
Message-ID: <12882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12882
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed maria via my config:

```
  services.mysql = {
    enable = true;
    package = pkgs.mysql;
  };
```

But I am not able to create a user in it. First try the following in Docker to see how it should work.

``` bash
> docker run --name mymaria -d -e MYSQL_ROOT_PASSWORD=root mariadb
> docker exec -it mymaria bash
> export TERM=dump
> mysql -u root -p -e "create database foo; create user 'bar' identified by 'password'; grant all privileges on foo.* to 'bar'@'%'; flush privileges;"
> mysql -u bar foo -p -e "show databases;"
```

Successfully prints:

```
+--------------------+
| Database           |
+--------------------+
| foo                |
| information_schema |
+--------------------+
```

but in NixOS, instead of printing the databases, it prints the following:

```
Error 1044: (42000): Access denied for user 'bar'@'localhost'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12882
