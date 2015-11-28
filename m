From: "Thomas Mader" <thomas.mader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dmd: Add checkPhase for druntime and phobos and fixing loading of libcurl.so and wrong path in datetime.d
Date: Sat, 28 Nov 2015 17:45:16 +0000
Message-ID: <11327.patch.0a6af27d2442@nixpkgs.nixlore.dev>
In-Reply-To: <11327@nixpkgs.nixlore.dev>
References: <11327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11327/commits/0a6af27d2442fefe068e38289eb206affdb67ade
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 30 ++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 7704e76b72a0..263059b56ce2 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, callPackage, fetchurl, unzip, which, makeWrapper, gcc }:
+{ stdenv, callPackage, fetchurl, unzip, curl, which, tzdata, makeWrapper, gcc }:
 
 let
   bootstrap = callPackage ./dmd.2.067.1.nix { };
@@ -13,24 +13,44 @@ stdenv.mkDerivation rec {
     sha256 = "1g1sff6zp8cnzrlffwjfh0ff2y2ijhd558nz5fhbwwffrjgz4wwc";
   };
 
-  buildInputs = [ unzip which makeWrapper ];
+  buildInputs = [ unzip curl which tzdata makeWrapper ];
+
+  prePatch = ''
+      #Ugly hack to fix the hardcoded path to zoneinfo in the source file.
+      substituteInPlace src/phobos/std/datetime.d --replace /usr/share/zoneinfo/ ${tzdata}/share/zoneinfo/
+      #Ugly hack so the dlopen call has a chance to succeed.
+      substituteInPlace src/phobos/std/net/curl.d --replace libcurl.so ${curl}/lib/libcurl.so
+  '';
 
   # Allow to use "clang++", commented in Makefile
   postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
+      #I think this is not needed at all because the Makefile sets the proper compiler per OS.
+      #I need to check that theory on an OSX machine.
       substituteInPlace src/dmd/posix.mak --replace g++ clang++
   '';
 
   buildPhase = ''
       cd src/dmd
-      make -f posix.mak INSTALL_DIR=$out HOST_DC=${bootstrap}/bin/dmd
+      make -f posix.mak INSTALL_DIR=$out HOST_DC=${bootstrap}/bin/dmd BUILD=release
       export DMD=$PWD/dmd
       cd ../druntime
-      make -f posix.mak INSTALL_DIR=$out DMD=$DMD
+      make -f posix.mak INSTALL_DIR=$out DMD=$DMD BUILD=release
       cd ../phobos
-      make -f posix.mak INSTALL_DIR=$out DMD=$DMD
+      make -f posix.mak INSTALL_DIR=$out DMD=$DMD BUILD=release
       cd ../..
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    export DMD=$PWD/src/dmd/dmd
+    cd src/druntime
+    make -f posix.mak unittest DMD=$DMD BUILD=release
+    cd ../phobos
+    make -f posix.mak unittest DMD=$DMD BUILD=release
+    cd ../..
+  '';
+
   installPhase = ''
       cd src/dmd
       mkdir $out
