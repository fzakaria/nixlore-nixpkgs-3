From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] php: add option config.php.systemd
Date: Thu, 06 Dec 2018 10:10:30 +0000
Message-ID: <51612.patch.9c5311251aa6@nixpkgs.nixlore.dev>
In-Reply-To: <51612@nixpkgs.nixlore.dev>
References: <51612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51612/commits/9c5311251aa6ca9388cef07999ec604aae401812
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix               | 2 ++
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 03a235ae3849..67ba470ac01b 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -13,6 +13,7 @@ let
   { version
   , sha256
   , extraPatches ? []
+  , withSystemd ? config.php.systemd or stdenv.isLinux
   , imapSupport ? config.php.imap or (!stdenv.isDarwin)
   , ldapSupport ? config.php.ldap or true
   , mhashSupport ? config.php.mhash or true
@@ -68,7 +69,7 @@ let
 
       nativeBuildInputs = [ pkgconfig autoconf ];
       buildInputs = [ flex bison pcre ]
-        ++ optional stdenv.isLinux systemd
+        ++ optional withSystemd systemd
         ++ optionals imapSupport [ uwimap openssl pam ]
         ++ optionals curlSupport [ curl openssl ]
         ++ optionals ldapSupport [ openldap openssl ]
@@ -105,7 +106,7 @@ let
         "--with-pcre-regex=${pcre.dev} PCRE_LIBDIR=${pcre}"
       ]
       ++ optional stdenv.isDarwin "--with-iconv=${libiconv}"
-      ++ optional stdenv.isLinux  "--with-fpm-systemd"
+      ++ optional withSystemd "--with-fpm-systemd"
       ++ optionals imapSupport [
         "--with-imap=${uwimap}"
         "--with-imap-ssl"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 78aa59d48f29..daa1d12ffe62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7859,12 +7859,14 @@ in
   php71-unit = php71.override {
     config.php.embed = true;
     config.php.apxs2 = false;
+    config.php.systemd = false;
     config.php.fpm = false;
   };
 
   php72-unit = php72.override {
     config.php.embed = true;
     config.php.apxs2 = false;
+    config.php.systemd = false;
     config.php.fpm = false;
   };
 
