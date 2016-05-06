From: "Pradeep Gowda" <pradeep@btbytes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmd: 2.067.1 -> 2.070.2
Date: Fri, 06 May 2016 02:41:36 +0000
Message-ID: <15256.patch.7e1affa50fd1@nixpkgs.nixlore.dev>
In-Reply-To: <15256@nixpkgs.nixlore.dev>
References: <15256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15256/commits/7e1affa50fd1363be73cb28f9f44a48948ccdad0
X-GitHub-Login: btbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix           | 12 ++++++------
 pkgs/development/compilers/rdmd/default.nix          |  6 +++---
 .../development/tools/build-managers/dub/default.nix |  2 +-
 3 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 12e8745ece16..ae7b98e52e9f 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchurl, unzip, curl, makeWrapper }:
+{ stdenv, fetchurl, unzip, curl, makeWrapper, which }:
 
 stdenv.mkDerivation {
-  name = "dmd-2.067.1";
+  name = "dmd-2.070.2";
 
   src = fetchurl {
-    url = http://downloads.dlang.org/releases/2015/dmd.2.067.1.zip;
-    sha256 = "0ny99vfllvvgcl79pwisxcdnb3732i827k9zg8c0j4s0n79k5z94";
+    url = http://downloads.dlang.org/releases/2016/dmd.2.070.2.zip;
+    sha256 = "011cfa86bee8dd924bde870e338687d728d4d81578f8a9803401ed405cef70dd";
   };
 
-  buildInputs = [ unzip curl makeWrapper ];
+  buildInputs = [ unzip curl makeWrapper which ];
 
   postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
       # Allow to use "clang++", commented in Makefile
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   # Buid and install are based on http://wiki.dlang.org/Building_DMD
   buildPhase = ''
       cd src/dmd
-      make -f posix.mak INSTALL_DIR=$out
+      make -f posix.mak INSTALL_DIR=$out AUTO_BOOTSTRAP=1
       export DMD=$PWD/dmd
       cd ../druntime
       make -f posix.mak INSTALL_DIR=$out DMD=$DMD
diff --git a/pkgs/development/compilers/rdmd/default.nix b/pkgs/development/compilers/rdmd/default.nix
index 38473897698d..59252552b815 100644
--- a/pkgs/development/compilers/rdmd/default.nix
+++ b/pkgs/development/compilers/rdmd/default.nix
@@ -1,13 +1,13 @@
 {stdenv, lib, fetchurl, dmd}:
 
 stdenv.mkDerivation {
-  name = "rdmd-2.067.0";
+  name = "rdmd-2.071.0";
 
   buildInputs = [ dmd ];
 
   src = fetchurl {
-    url = "https://github.com/D-Programming-Language/tools/archive/v2.067.0.tar.gz";
-    sha256 = "2702ecda0427c675084d9b688449bc8c8392fd73e30257d79e2488640d5a9982";
+    url = "https://github.com/dlang/tools/archive/v2.071.0.tar.gz";
+    sha256 = "e41f444cb85ee2ca723abc950c1f875d9e0004d92208a883454ff2b8efd2c441";
   };
 
   buildPhase = ''
diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
index 5394829a8308..db3feb0c8291 100644
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ b/pkgs/development/tools/build-managers/dub/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
     sha256 = "1j2cs2mvaj6bjjicabq6lh97nx0v4b2k6pj4cmywki7hf3i1p8yy";
     rev = "v${version}";
     repo = "dub";
-    owner = "D-Programming-Language";
+    owner = "dlang";
   };
 
   buildInputs = [ curl ];
