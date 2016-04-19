From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php: remove reference to build dependencies
Date: Tue, 19 Apr 2016 12:05:27 +0000
Message-ID: <14822.patch.a7a281e782ad@nixpkgs.nixlore.dev>
In-Reply-To: <14822@nixpkgs.nixlore.dev>
References: <14822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14822/commits/a7a281e782adc27f19b871ceac0e1c4d55e14c51
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index a618fd85d719..50d91affbfc9 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -275,6 +275,9 @@ let
         cp php.ini-production $iniFile
       '';
 
+      # Also strip libphp5.so which resides in /modules
+      stripDebugList= [ "lib" "modules" "bin" "sbin" ];
+
       src = fetchurl {
         url = "http://www.php.net/distributions/php-${version}.tar.bz2";
         inherit sha256;
