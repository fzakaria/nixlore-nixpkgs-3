From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Wed, 06 Nov 2019 15:02:14 +0000
Message-ID: <72780.c550349471@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550349471
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch:
```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 4778f08560d..5ffe54bdd7d 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -5,6 +5,7 @@
 , libxslt, libmcrypt, bzip2, icu, openldap, cyrus_sasl, libmhash, unixODBC
 , uwimap, pam, gmp, apacheHttpd, libiconv, systemd, libsodium, html-tidy, libargon2
 , libzip, valgrind
+, oniguruma, gnused
 }:

 with lib;
@@ -76,6 +77,7 @@ let

       nativeBuildInputs = [ autoconf bison libtool pkgconfig re2c ];
       buildInputs = [ ]
+        ++ optional (versionAtLeast version "7.4") oniguruma
         ++ optional (versionOlder version "7.3") pcre
         ++ optional (versionAtLeast version "7.3") pcre2
         ++ optional withSystemd systemd
@@ -211,6 +213,7 @@ let
           --includedir=$dev/include)

         ./buildconf --force
+        substituteInPlace configure --replace "\$SED" "${gnused}/bin/sed"
       '';

       postInstall = ''
@@ -227,7 +230,10 @@ let
       '';

       src = fetchurl {
-        url = "https://www.php.net/distributions/php-${version}.tar.bz2";
+        url = [
+          "https://downloads.php.net/~derick/php-${version}.tar.xz"
+          "https://www.php.net/distributions/php-${version}.tar.bz2"
+        ];
         inherit sha256;
       };

@@ -268,4 +274,9 @@ in {
     # https://bugs.php.net/bug.php?id=76826
     extraPatches = optional stdenv.isDarwin ./php73-darwin-isfinite.patch;
   };
+
+  php74 = generic {
+    version = "7.4.0RC5";
+    sha256 = "1qcnm12b7wgs4i9i0gqa8ff3469wnxjf354jv8kwcakgw2pk57rj";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e0a6b21a162..f09813ec6b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8970,7 +8970,8 @@ in
     stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
   })
     php72
-    php73;
+    php73
+    php74;

   php-embed = php73-embed;

```

`./result/bin/php -i | grep mysql`
```
mysqli
Client API library version => mysqlnd 7.4.0RC5
mysqli.allow_local_infile => Off => Off
mysqli.allow_persistent => On => On
mysqli.default_host => no value => no value
mysqli.default_port => 3306 => 3306
mysqli.default_pw => no value => no value
mysqli.default_socket => /run/mysqld/mysqld.sock => /run/mysqld/mysqld.sock
mysqli.default_user => no value => no value
mysqli.max_links => Unlimited => Unlimited
mysqli.max_persistent => Unlimited => Unlimited
mysqli.reconnect => Off => Off
mysqli.rollback_on_cached_plink => Off => Off
mysqlnd
mysqlnd => enabled
Version => mysqlnd 7.4.0RC5
Loaded plugins => mysqlnd,debug_trace,auth_plugin_mysql_native_password,auth_plugin_mysql_clear_password,auth_plugin_caching_sha2_password,auth_plugin_sha256_password
API Extensions => mysqli,pdo_mysql
PDO drivers => mysql, odbc, pgsql, sqlite
pdo_mysql
Client API version => mysqlnd 7.4.0RC5
pdo_mysql.default_socket => /run/mysqld/mysqld.sock => /run/mysqld/mysqld.sock
```
