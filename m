From: "Claas Augner" <github@caugner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: add imagick + mailparse support
Date: Fri, 22 Jun 2018 09:52:46 +0000
Message-ID: <42363.patch.ef3d06823673@nixpkgs.nixlore.dev>
In-Reply-To: <42363@nixpkgs.nixlore.dev>
References: <42363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42363/commits/ef3d06823673e57d6f26fb61450c5e98dfad75f5
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index a669d71036a8..1076f499551c 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -230,6 +230,14 @@ let
           configureFlags = ["--with-sodium=${libsodium.dev}"];
           buildInputs = [libsodium];
         };
+
+        imagick = {
+          configureFlags = ["--enable-imagick"];
+        };
+
+        mailparse = {
+          configureFlags = ["--enable-mailparse"];
+        };
       };
 
       cfg = {
@@ -270,6 +278,8 @@ let
         ztsSupport = config.php.zts or false;
         calendarSupport = config.php.calendar or true;
         sodiumSupport = (lib.versionAtLeast version "7.2") && config.php.sodium or true;
+        imagickSupport = config.php.imagick or true;
+        mailparseSupport = config.php.mailparse or true;
       };
 
       hardeningDisable = [ "bindnow" ];
