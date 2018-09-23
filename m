From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 15:50:40 +0000
Message-ID: <47227.patch.19765ecfb325@nixpkgs.nixlore.dev>
In-Reply-To: <47227@nixpkgs.nixlore.dev>
References: <47227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47227/commits/19765ecfb3253dc9b7d7bfb26a22b72469144173
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP tries to discover the mysql default socket path during configure
phase by probing the file system:
https://github.com/php/php-src/blob/cf3b852109a88a11370d0207cd3b72a53b6a64c3/ext/mysqli/config.m4#L4

This obviously fails to discover /run/mysqld/mysqld.sock, which is being
used (hardcoded) across all MySQL flavours.

This leads to PHP having no mysql socket path set for the mysql[i]
extensions, and `/tmp/mysql.sock` set for pdo_mysql,
meaning one currently has to manually configure and set it in php.ini.

Luckily, PHP supports setting that path via
`--with-mysql-sock=/run/mysqld/mysqld.sock` during configure phase,
so let's do this as soon as one of the three modules is enabled.

(cherry picked from commit baa04e4204b80225c5086611f305a0c412dc9967)
---
 pkgs/development/interpreters/php/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index ebed1e4cfe5b..a538b2c83a1a 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -115,12 +115,14 @@ let
         };
 
         mysql = {
-          configureFlags = ["--with-mysql${if mysqlndSupport then "=mysqlnd" else ""}"];
+          configureFlags = ["--with-mysql${if mysqlndSupport then "=mysqlnd" else ""}"
+                            "--with-mysql-sock=/run/mysqld/mysqld.sock"];
           buildInputs = mysqlBuildInputs;
         };
 
         mysqli = {
-          configureFlags = ["--with-mysqli=${if mysqlndSupport then "mysqlnd" else "${mysql.connector-c}/bin/mysql_config"}"];
+          configureFlags = ["--with-mysqli=${if mysqlndSupport then "mysqlnd" else "${mysql.connector-c}/bin/mysql_config"}"
+                            "--with-mysql-sock=/run/mysqld/mysqld.sock"];
           buildInputs = mysqlBuildInputs;
         };
 
@@ -131,7 +133,8 @@ let
         };
 
         pdo_mysql = {
-          configureFlags = ["--with-pdo-mysql=${if mysqlndSupport then "mysqlnd" else mysql.connector-c}"];
+          configureFlags = ["--with-pdo-mysql=${if mysqlndSupport then "mysqlnd" else mysql.connector-c}"
+                            "--with-mysql-sock=/run/mysqld/mysqld.sock"];
           buildInputs = mysqlBuildInputs;
         };
 
