From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hdf5: build with cmake
Date: Tue, 12 Apr 2016 11:32:20 +0000
Message-ID: <14622.patch.b9abb010f478@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622/commits/b9abb010f4783160604ddd1214605fb0deb6c30f
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows hdf5 to generate its package file: hdf5-config.cmake.
It provides dependency information to CMake based buildsystems.
---
 pkgs/tools/misc/hdf5/bin-mv.patch        | 30 ---------------------
 pkgs/tools/misc/hdf5/default.nix         | 33 +++++++++++++++++-------
 pkgs/tools/misc/hdf5/hl-H5LDpublic.patch | 10 +++++++
 3 files changed, 33 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/tools/misc/hdf5/bin-mv.patch
 create mode 100644 pkgs/tools/misc/hdf5/hl-H5LDpublic.patch

diff --git a/pkgs/tools/misc/hdf5/bin-mv.patch b/pkgs/tools/misc/hdf5/bin-mv.patch
deleted file mode 100644
index 45649977e566..000000000000
--- a/pkgs/tools/misc/hdf5/bin-mv.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff -rc hdf5-1.8.5/configure hdf5-1.8.5-new/configure
-*** hdf5-1.8.5/configure	2010-06-04 20:26:04.000000000 +0200
---- hdf5-1.8.5-new/configure	2010-08-02 10:30:26.000000000 +0200
-***************
-*** 30587,30598 ****
-    sed 's/#define /#define H5_/' <src/H5config.h |\
-      sed 's/#undef /#undef H5_/' >pubconf
-    if test ! -f src/H5pubconf.h; then
-!     /bin/mv -f pubconf src/H5pubconf.h
-    elif (diff pubconf src/H5pubconf.h >/dev/null); then
-      rm -f pubconf
-      echo "src/H5pubconf.h is unchanged"
-    else
-!     /bin/mv -f pubconf src/H5pubconf.h
-    fi
-    echo "Post process src/libhdf5.settings"
-    sed '/^#/d' < src/libhdf5.settings > libhdf5.settings.TMP
---- 30587,30598 ----
-    sed 's/#define /#define H5_/' <src/H5config.h |\
-      sed 's/#undef /#undef H5_/' >pubconf
-    if test ! -f src/H5pubconf.h; then
-!     mv -f pubconf src/H5pubconf.h
-    elif (diff pubconf src/H5pubconf.h >/dev/null); then
-      rm -f pubconf
-      echo "src/H5pubconf.h is unchanged"
-    else
-!     mv -f pubconf src/H5pubconf.h
-    fi
-    echo "Post process src/libhdf5.settings"
-    sed '/^#/d' < src/libhdf5.settings > libhdf5.settings.TMP
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 11e1609ff0e9..f1d9a40e5478 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -1,5 +1,7 @@
 { stdenv
 , fetchurl
+, cmake
+, file
 , cpp ? false
 , gfortran ? null
 , zlib ? null
@@ -20,14 +22,16 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "http://www.hdfgroup.org/ftp/HDF5/releases/${name}/src/${name}.tar.bz2";
     sha256 = "1ilq8pn9lxbf2wj2rdzwqabxismznjj1d23iw6g78w0bl5dsxahk";
- };
+  };
+
+  patches = [ ./hl-H5LDpublic.patch ];
 
   passthru = {
     mpiSupport = (mpi != null);
     inherit mpi;
   };
 
-  buildInputs = []
+  buildInputs = [ cmake ]
     ++ optional (gfortran != null) gfortran
     ++ optional (szip != null) szip;
 
@@ -35,14 +39,23 @@ stdenv.mkDerivation rec {
     ++ optional (zlib != null) zlib
     ++ optional (mpi != null) mpi;
 
-  configureFlags = []
-    ++ optional cpp "--enable-cxx"
-    ++ optional (gfortran != null) "--enable-fortran"
-    ++ optional (szip != null) "--with-szlib=${szip}"
-    ++ optionals (mpi != null) ["--enable-parallel" "CC=${mpi}/bin/mpicc"]
-    ++ optional enableShared "--enable-shared";
-
-  patches = [./bin-mv.patch];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_C_FLAGS=-fPIC"
+    "-DHDF5_BUILD_HL_LIB=ON"
+    "-DHDF5_DISABLE_COMPILER_WARNINGS=ON"
+    "-DHDF5_BUILD_TOOLS=ON"
+    "-DCMAKE_EXE_LINKER_FLAGS=''"
+    "-DHDF5_INSTALL_DATA_DIR=share/hdf5"
+    "-DHDF5_INSTALL_CMAKE_DIR=share/cmake/hdf5"
+  ]
+    ++ stdenv.lib.optional (mpi != null)  "-DHDF5_ENABLE_PARALLEL=ON -DHDF5_BUILD_CPP_LIB:BOOL=OFF"
+    ++ stdenv.lib.optional (zlib != null) "-DHDF5_ENABLE_Z_LIB_SUPPORT:BOOL=ON"
+    ++ stdenv.lib.optionals (gfortran != null) [
+      "-DHDF5_BUILD_FORTRAN=ON"
+      "-DHDF5_ENABLE_F2003=ON"
+  ]
+  ;
 
   meta = {
     description = "Data model, library, and file format for storing and managing data";
diff --git a/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch b/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch
new file mode 100644
index 000000000000..7e091d04a579
--- /dev/null
+++ b/pkgs/tools/misc/hdf5/hl-H5LDpublic.patch
@@ -0,0 +1,10 @@
+--- a/hl/src/CMakeLists.txt 2016-04-11 22:26:02.932898133 +0200
++++ b/hl/src/CMakeLists.txt	2016-04-11 22:26:21.928234233 +0200
+@@ -24,6 +24,7 @@
+     ${HDF5_HL_SRC_SOURCE_DIR}/H5LTpublic.h
+     ${HDF5_HL_SRC_SOURCE_DIR}/H5PTpublic.h
+     ${HDF5_HL_SRC_SOURCE_DIR}/H5TBpublic.h
++    ${HDF5_HL_SRC_SOURCE_DIR}/H5LDpublic.h
+     ${HDF5_HL_SRC_SOURCE_DIR}/hdf5_hl.h
+ )
+ 
