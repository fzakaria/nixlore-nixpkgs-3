From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] remove avr gcc from inputs (it should be rebuit with C++ support)
Date: Sat, 01 Dec 2012 02:02:18 +0000
Message-ID: <205.patch.495f4c597f66@nixpkgs.nixlore.dev>
In-Reply-To: <205@nixpkgs.nixlore.dev>
References: <205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205/commits/495f4c597f664be45049d625d7d9a6ae5dddd5ca
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/arduino/ino/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/arduino/ino/default.nix b/pkgs/development/arduino/ino/default.nix
index 84961f2af59c..dc658016acb4 100644
--- a/pkgs/development/arduino/ino/default.nix
+++ b/pkgs/development/arduino/ino/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, buildPythonPackage, minicom, avrdude, arduino_core, avrgcclibc }:
+{ stdenv, fetchurl, buildPythonPackage, minicom, avrdude, arduino_core }:
 
 buildPythonPackage {
   name = "ino-0.3.4";
@@ -9,7 +9,8 @@ buildPythonPackage {
     sha256 = "1v7z3da31cv212k28aci269qkg92p377fm7i76rymjjpjra7payv";
   };
 
-  propagatedBuildInputs = [ minicom avrdude arduino_core avrgcclibc ];
+  # TODO: add avrgcclibc, it must be rebuild with C++ support
+  propagatedBuildInputs = [ minicom avrdude arduino_core ];
 
   patchPhase = ''
     echo "Patching Arduino distribution path"
