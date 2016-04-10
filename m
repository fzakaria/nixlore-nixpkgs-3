From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: re-enable mysql support
Date: Sun, 10 Apr 2016 21:35:41 +0000
Message-ID: <14580.patch.6a0702b5f7c7@nixpkgs.nixlore.dev>
In-Reply-To: <14580@nixpkgs.nixlore.dev>
References: <14580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14580/commits/6a0702b5f7c7d16061ab7f71f27281ff04412634
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 464b56f fixes issue #14351
---
 pkgs/development/interpreters/php/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 6266f8880b2b..fc8041b597b4 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -99,9 +99,7 @@ let
         };
 
         mysql = {
-          configureFlags =
-            throw "MySQL support in PHP is broken! (See https://github.com/NixOS/nixpkgs/issues/14351.)";
-            #["--with-mysql=${mysql.lib}"];
+          configureFlags = ["--with-mysql=${mysql.lib}"];
           buildInputs = [ mysql.lib ];
         };
 
@@ -217,9 +215,9 @@ let
         imapSupport = config.php.imap or true;
         ldapSupport = config.php.ldap or true;
         mhashSupport = config.php.mhash or true;
-        mysqlSupport = (!php7) && (config.php.mysql or false);
-        mysqliSupport = config.php.mysqli or false;
-        pdo_mysqlSupport = config.php.pdo_mysql or false;
+        mysqlSupport = (!php7) && (config.php.mysql or true);
+        mysqliSupport = config.php.mysqli or true;
+        pdo_mysqlSupport = config.php.pdo_mysql or true;
         libxml2Support = config.php.libxml2 or true;
         apxs2Support = config.php.apxs2 or true;
         bcmathSupport = config.php.bcmath or true;
