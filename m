From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] /run/mysqld now 0755 (instead 0700)
Date: Mon, 20 Apr 2015 13:32:56 +0000
Message-ID: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# prolog

marc weber added a 0700 default permission on the mysql socket and i don't know his motivations. maybe using 0755 as a default is not a good idea security wise? maybe i should put the wwwrun user also into the mysql group?

please think/discuss before hitting 'merge'.
# issue

not 100% sure why it worked previosly and why the more recent system fails but it might have something to do with my recent IPv6 adaption.

if i use 'localhost' as for mysql server host, instead of '127.0.0.1' inside the php scripts, for instance in mediawiki, the mysql database won't be usable:

```
(Can't contact the database server: Can't connect to local MySQL server through socket '/run/mysqld/mysqld.sock' (13 "Permission denied") (localhost))
```

mysql is available via ipv4 localhost and not via ipv6 at all:

```
netstat -tulpen | grep mysql
tcp        0      0 0.0.0.0:3306            0.0.0.0:*               LISTEN      84         21759      1935/mysqld 
```

ls -la /run/ | grep mysqld
drwx------  2 mysql root     80 Apr 20 14:26 mysqld
## ubuntu 14.04 default

```
$ ls -la /run/ | grep mysql
drwxr-xr-x  2 mysql      root         80 Mar 27 23:53 mysqld

$ ls -la /run/mysqld/
total 4
drwxr-xr-x  2 mysql root   80 Mar 27 23:53 .
drwxr-xr-x 29 root  root  900 Apr 20 14:40 ..
-rw-rw----  1 mysql mysql   5 Mar 27 23:53 mysqld.pid
srwxrwxrwx  1 mysql mysql   0 Mar 27 23:53 mysqld.sock
```
# fix

when i issue:

```
chmod 0755 /run/mysqld/
```

then the webapp in question starts to work immediately afterwards.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7482
base-commit: ac90fa0a3a356488b062f47d7d1b118359f8b3fc
