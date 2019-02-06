From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] petsc: 3.8.4 -> 3.10.3
Date: Wed, 06 Feb 2019 19:27:00 +0000
Message-ID: <55358.patch.c2f003bbadc3@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/c2f003bbadc39829c0aaec9a6df292a2fb05b394
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/petsc/default.nix  | 79 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  5 +-
 2 files changed, 63 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index ac8129c9032f..103aaad64518 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -1,50 +1,89 @@
 { stdenv
 , fetchurl
-, blas
 , gfortran
+, pkgconfig
+, python2
+, blas
+, hdf5
+, hypre
 , liblapack
-, python }:
+, metis
+, mumps
+, openmpi
+, openssh
+, scalapack
+, scotch
+, spai
+, suitesparse
+, superlu
+, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
+  version = "3.10.3";
   name = "petsc-${version}";
-  version = "3.8.4";
 
   src = fetchurl {
     url = "http://ftp.mcs.anl.gov/pub/petsc/release-snapshots/petsc-${version}.tar.gz";
-    sha256 = "1iy49gagxncx09d88kxnwkj876p35683mpfk33x37165si6xqy4z";
+    sha256 = "1r4dvkrmsx2sxzm7krwvji4c1pl4girmihj0xr7n14g0pamnn46d";
   };
 
-  nativeBuildInputs = [ blas gfortran.cc.lib liblapack python ];
+  nativeBuildInputs = [
+    gfortran
+    pkgconfig
+    python2
+  ] ++ stdenv.lib.optional stdenv.isDarwin [ fixDarwinDylibNames ];
+
+  buildInputs = [
+    blas
+    hdf5
+    hypre
+    liblapack
+    metis
+    mumps
+    openmpi
+    openssh
+    scalapack
+    scotch
+    spai
+    suitesparse
+    superlu
+  ];
 
   prePatch = stdenv.lib.optionalString stdenv.isDarwin ''
     substituteInPlace config/install.py \
       --replace /usr/bin/install_name_tool install_name_tool
+    substituteInPlace config/BuildSystem/config/packages/MUMPS.py \
+      --replace "'libmpiseq.a'" ""
   '';
 
   preConfigure = ''
     patchShebangs .
-    configureFlagsArray=(
-      $configureFlagsArray
-      "--CC=$CC"
-      "--with-cxx=0"
-      "--with-fc=0"
-      "--with-mpi=0"
-      "--with-blas-lib=[${blas}/lib/libblas.a,${gfortran.cc.lib}/lib/libgfortran.a]"
-      "--with-lapack-lib=[${liblapack}/lib/liblapack.a,${gfortran.cc.lib}/lib/libgfortran.a]"
-    )
   '';
 
-  postInstall = ''
-    rm $out/bin/petscmpiexec
-    rm $out/bin/popup
-    rm $out/bin/uncrustify.cfg
-    rm -rf $out/bin/win32fe
-  '';
+  configureFlags = [
+    "--COPTFLAGS=\"-g -O2\""
+    "--CXXOPTFLAGS=\"-g -O2\""
+    "--with-debugging=yes"
+    "--with-fortran-bindings=no"
+    "--with-hdf5-dir=${hdf5}"
+    "--with-hypre-dir=${hypre}"
+    "--with-metis-dir=${metis}"
+    "--with-mumps-dir=${mumps}"
+    "--with-scalapack-dir=${scalapack}"
+    "--with-ptscotch-dir=${scotch}"
+    "--with-spai-dir=${spai}"
+    "--with-suitesparse-dir=${suitesparse}"
+    "--with-superlu-dir=${superlu}"
+  ];
+
+  doCheck = true;
+  checkTarget = "test";
 
   meta = {
     description = "Library of linear algebra algorithms for solving partial differential equations";
     homepage = https://www.mcs.anl.gov/petsc/index.html;
     platforms = stdenv.lib.platforms.all;
     license = stdenv.lib.licenses.bsd2;
+    maintainers = with stdenv.lib.maintainers; [ jamtrott ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27b3905f6ca9..a2e81da20028 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21675,7 +21675,10 @@ in
 
   rubiks = callPackage ../development/libraries/science/math/rubiks { };
 
-  petsc = callPackage ../development/libraries/science/math/petsc { };
+  petsc = callPackage ../development/libraries/science/math/petsc {
+    blas = openblas;
+    hdf5 = hdf5-mpi;
+  };
 
   parmetis = callPackage ../development/libraries/science/math/parmetis {
     mpi = openmpi;
