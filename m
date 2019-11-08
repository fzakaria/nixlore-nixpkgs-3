From: "klntsky" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: 1.9 -> 2.7
Date: Fri, 08 Nov 2019 18:39:40 +0000
Message-ID: <73068.patch.4060d27b43ff@nixpkgs.nixlore.dev>
In-Reply-To: <73068@nixpkgs.nixlore.dev>
References: <73068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73068/commits/4060d27b43ffb4d434343adb2a178830f5066ccc
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/picat/default.nix | 22 +++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
index b520a5e703c8..71e812b4c8f0 100644
--- a/pkgs/development/compilers/picat/default.nix
+++ b/pkgs/development/compilers/picat/default.nix
@@ -1,27 +1,29 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, zlib, gcc7Stdenv }:
 
-stdenv.mkDerivation {
-  name = "picat-1.9-4";
+gcc7Stdenv.mkDerivation {
+  name = "picat-2.7b12";
 
   src = fetchurl {
-    url = http://picat-lang.org/download/picat19_src.tar.gz;
-    sha256 = "0wvl95gf4pjs93632g4wi0mw1glzzhjp9g4xg93ll2zxggbxibli";
+    url = http://picat-lang.org/download/picat27b12_src.tar.gz;
+    sha256 = "0hqfrgi5qlq3l5wnpxfk8spk9zly13npzaas57fbhsn7sdaksjj6";
   };
 
-  ARCH = if stdenv.hostPlatform.system == "i686-linux" then "linux32"
-         else if stdenv.hostPlatform.system == "x86_64-linux" then "linux64"
-         else throw "Unsupported system";
+  ARCH = if stdenv.hostPlatform.system == "x86_64-linux" then "linux64"
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then "mac64"
+    else throw "Unsupported system";
 
   hardeningDisable = [ "format" ];
 
+  buildInputs = [ zlib ];
+
   buildPhase = ''
     cd emu
-    make -f Makefile.picat.$ARCH
+    make -f Makefile.$ARCH
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    cp picat_$ARCH $out/bin/picat
+    cp picat $out/bin/picat
   '';
 
   meta = {
