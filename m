From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Improved arduino-core and ino
Date: Sat, 01 Dec 2012 02:02:17 +0000
Message-ID: <205.patch.25f0472564d1@nixpkgs.nixlore.dev>
In-Reply-To: <205@nixpkgs.nixlore.dev>
References: <205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205/commits/25f0472564d13933b36c9bbba84bda00776f0f12
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/arduino-core/default.nix | 1 +
 pkgs/development/arduino/ino/default.nix          | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
index 27d712274245..f1be290b190e 100644
--- a/pkgs/development/arduino/arduino-core/default.nix
+++ b/pkgs/development/arduino/arduino-core/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation rec {
     description = "Arduino libraries";
     homepage = http://arduino.cc/;
     license = "GPL";
+    maintainers = [ stdenv.lib.maintainers.antono ];
   }; 
 }
diff --git a/pkgs/development/arduino/ino/default.nix b/pkgs/development/arduino/ino/default.nix
index d63a610666d5..84961f2af59c 100644
--- a/pkgs/development/arduino/ino/default.nix
+++ b/pkgs/development/arduino/ino/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, buildPythonPackage, minicom, avrdude, arduino_core }:
+{ stdenv, fetchurl, buildPythonPackage, minicom, avrdude, arduino_core, avrgcclibc }:
 
 buildPythonPackage {
   name = "ino-0.3.4";
@@ -9,7 +9,7 @@ buildPythonPackage {
     sha256 = "1v7z3da31cv212k28aci269qkg92p377fm7i76rymjjpjra7payv";
   };
 
-  propagatedBuildInputs = [ minicom avrdude arduino_core ];
+  propagatedBuildInputs = [ minicom avrdude arduino_core avrgcclibc ];
 
   patchPhase = ''
     echo "Patching Arduino distribution path"
