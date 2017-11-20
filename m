From: "Eric Litak" <elitak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: tidySupport option
Date: Mon, 20 Nov 2017 06:38:47 +0000
Message-ID: <31849.patch.d553331b9da0@nixpkgs.nixlore.dev>
In-Reply-To: <31849@nixpkgs.nixlore.dev>
References: <31849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31849/commits/d553331b9da0a898f5ba9a7dc86207a7ada5b3d1
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 3032b5e4c2a1..6a35b0f59e58 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -4,7 +4,7 @@
 , mysql, libxml2, readline, zlib, curl, postgresql, gettext
 , openssl, pcre, pkgconfig, sqlite, config, libjpeg, libpng, freetype
 , libxslt, libmcrypt, bzip2, icu, openldap, cyrus_sasl, libmhash, freetds
-, uwimap, pam, gmp, apacheHttpd, libiconv, systemd, libsodium }:
+, uwimap, pam, gmp, apacheHttpd, libiconv, systemd, libsodium, libtidy }:
 
 let
 
@@ -230,6 +230,11 @@ let
           configureFlags = ["--with-sodium=${libsodium.dev}"];
           buildInputs = [libsodium];
         };
+
+        tidy = {
+          configureFlags = [ "--with-tidy=${libtidy}" ];
+          buildInputs = [ libtidy ];
+        };
       };
 
       cfg = {
@@ -270,6 +275,7 @@ let
         ztsSupport = config.php.zts or false;
         calendarSupport = config.php.calendar or true;
         sodiumSupport = (lib.versionAtLeast version "7.2") && config.php.sodium or true;
+        tidySupport = php7 && config.php.tidy or true;
       };
 
       hardeningDisable = [ "bindnow" ];
