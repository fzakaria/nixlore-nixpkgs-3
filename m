From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] petsc: use configureFlagsArray
Date: Fri, 18 Aug 2017 11:33:19 +0000
Message-ID: <28368.patch.2fa23795ab1c@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368/commits/2fa23795ab1cd64b52cf46e51e204e4d1a8a83c2
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/petsc/default.nix  | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index e4667fd2ffd1..81c11c5ce8d1 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -5,9 +5,9 @@
 , liblapack
 , python }:
 
-let version = "3.7.6";
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "petsc-${version}";
+  version = "3.7.6";
 
   src = fetchurl {
     url = "http://ftp.mcs.anl.gov/pub/petsc/release-snapshots/petsc-${version}.tar.gz";
@@ -16,15 +16,18 @@ in stdenv.mkDerivation {
 
   nativeBuildInputs = [ blas gfortran.cc.lib liblapack python ];
 
-  configurePhase = ''
-    ./configure --prefix=$out \
-      --CC=$CC \
-      --with-cxx=0 \
-      --with-fc=0 \
-      --with-mpi=0 \
-      --with-blas-lib=[${blas}/lib/libblas.a,${gfortran.cc.lib}/lib/libgfortran.a] \
-      --with-lapack-lib=[${liblapack}/lib/liblapack.a,${gfortran.cc.lib}/lib/libgfortran.a]
-    '';
+  preConfigure = ''
+    patchShebangs .
+    configureFlagsArray=(
+      $configureFlagsArray
+      "--CC=$CC"
+      "--with-cxx=0"
+      "--with-fc=0"
+      "--with-mpi=0"
+      "--with-blas-lib=[${blas}/lib/libblas.a,${gfortran.cc.lib}/lib/libgfortran.a]"
+      "--with-lapack-lib=[${liblapack}/lib/liblapack.a,${gfortran.cc.lib}/lib/libgfortran.a]"
+    )
+  '';
 
   meta = {
     description = "Library of linear algebra algorithms for solving partial differential equations";
