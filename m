From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: 5.6.32 -> 5.6.38, 7.0.28 -> 7.0.32, 7.1.21 -> 7.1.24, 7.2.8 -> 7.2.12
Date: Thu, 15 Nov 2018 01:07:30 +0000
Message-ID: <50377.patch.bd850226028c@nixpkgs.nixlore.dev>
In-Reply-To: <50377@nixpkgs.nixlore.dev>
References: <50377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50377/commits/bd850226028c41ba778dd5fc418c94abd7a279ac
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also make Darwin align itself to Linux versions, due to CVE-2018-17082
forcing our hand on this. This means Darwin must compile without intl.

Fixes https://github.com/NixOS/nixpkgs/issues/50368
---
 pkgs/development/interpreters/php/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index a538b2c83a1a..c8153e6f8c84 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -6,6 +6,7 @@
 , libxslt, libmcrypt, bzip2, icu, openldap, cyrus_sasl, libmhash, freetds
 , uwimap, pam, gmp, apacheHttpd, libiconv, systemd, libsodium }:
 
+assert (config.php.intl or false) -> !stdenv.isDarwin;
 let
 
   generic =
@@ -260,7 +261,7 @@ let
         opensslSupport = config.php.openssl or true;
         mbstringSupport = config.php.mbstring or true;
         gdSupport = config.php.gd or true;
-        intlSupport = config.php.intl or true;
+        intlSupport = config.php.intl or (!stdenv.isDarwin);
         exifSupport = config.php.exif or true;
         xslSupport = config.php.xsl or false;
         mcryptSupport = config.php.mcrypt or true;
@@ -351,12 +352,12 @@ in {
   };
 
   php71 = generic {
-    version = "7.1.21";
-    sha256 = "104mn4kppklb21hgz1a50kgmc0ak5y996sx990xpc8yy9dbrqh62";
+    version = "7.1.24";
+    sha256 = "02qy76krbdhlbkzs9k1sa5mgmj0qnbb8gcf1j3q0cq3z7kkj9pk6";
   };
 
   php72 = generic {
-    version = "7.2.8";
-    sha256 = "1rky321gcvjm0npbfd4bznh36an0y14viqcvn4yzy3x643sni00z";
+    version = "7.2.12";
+    sha256 = "1dpnbsv4bdlc5v40ddddi971f456jp1qrn89w5di1dj70g1c895p";
   };
 }
