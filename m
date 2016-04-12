From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Revert "hdf5: build with cmake"
Date: Tue, 12 Apr 2016 11:32:24 +0000
Message-ID: <14622.patch.2093729c5dc1@nixpkgs.nixlore.dev>
In-Reply-To: <14622@nixpkgs.nixlore.dev>
References: <14622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14622/commits/2093729c5dc16158ffe88b35afd29e079415792b
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b9abb010f4783160604ddd1214605fb0deb6c30f.
---
 pkgs/tools/misc/hdf5/bin-mv.patch | 30 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/hdf5/default.nix  | 29 +++++++++--------------------
 2 files changed, 39 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/tools/misc/hdf5/bin-mv.patch

diff --git a/pkgs/tools/misc/hdf5/bin-mv.patch b/pkgs/tools/misc/hdf5/bin-mv.patch
new file mode 100644
index 000000000000..45649977e566
--- /dev/null
+++ b/pkgs/tools/misc/hdf5/bin-mv.patch
@@ -0,0 +1,30 @@
+diff -rc hdf5-1.8.5/configure hdf5-1.8.5-new/configure
+*** hdf5-1.8.5/configure	2010-06-04 20:26:04.000000000 +0200
+--- hdf5-1.8.5-new/configure	2010-08-02 10:30:26.000000000 +0200
+***************
+*** 30587,30598 ****
+    sed 's/#define /#define H5_/' <src/H5config.h |\
+      sed 's/#undef /#undef H5_/' >pubconf
+    if test ! -f src/H5pubconf.h; then
+!     /bin/mv -f pubconf src/H5pubconf.h
+    elif (diff pubconf src/H5pubconf.h >/dev/null); then
+      rm -f pubconf
+      echo "src/H5pubconf.h is unchanged"
+    else
+!     /bin/mv -f pubconf src/H5pubconf.h
+    fi
+    echo "Post process src/libhdf5.settings"
+    sed '/^#/d' < src/libhdf5.settings > libhdf5.settings.TMP
+--- 30587,30598 ----
+    sed 's/#define /#define H5_/' <src/H5config.h |\
+      sed 's/#undef /#undef H5_/' >pubconf
+    if test ! -f src/H5pubconf.h; then
+!     mv -f pubconf src/H5pubconf.h
+    elif (diff pubconf src/H5pubconf.h >/dev/null); then
+      rm -f pubconf
+      echo "src/H5pubconf.h is unchanged"
+    else
+!     mv -f pubconf src/H5pubconf.h
+    fi
+    echo "Post process src/libhdf5.settings"
+    sed '/^#/d' < src/libhdf5.settings > libhdf5.settings.TMP
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index d4f72d7a36fb..c3ae017130b0 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -1,7 +1,5 @@
 { stdenv
 , fetchurl
-, cmake
-, file
 , cpp ? false
 , gfortran ? null
 , zlib ? null
@@ -29,7 +27,7 @@ stdenv.mkDerivation rec {
     inherit mpi;
   };
 
-  buildInputs = [ cmake ]
+  buildInputs = []
     ++ optional (gfortran != null) gfortran
     ++ optional (szip != null) szip;
 
@@ -37,23 +35,14 @@ stdenv.mkDerivation rec {
     ++ optional (zlib != null) zlib
     ++ optional (mpi != null) mpi;
 
-  cmakeFlags = [
-    "-DCMAKE_BUILD_TYPE=Release"
-    "-DCMAKE_C_FLAGS=-fPIC"
-    "-DHDF5_BUILD_HL_LIB=ON"
-    "-DHDF5_DISABLE_COMPILER_WARNINGS=ON"
-    "-DHDF5_BUILD_TOOLS=ON"
-    "-DCMAKE_EXE_LINKER_FLAGS=''"
-    "-DHDF5_INSTALL_DATA_DIR=share/hdf5"
-    "-DHDF5_INSTALL_CMAKE_DIR=share/cmake/hdf5"
-  ]
-    ++ stdenv.lib.optional (mpi != null)  "-DHDF5_ENABLE_PARALLEL=ON -DHDF5_BUILD_CPP_LIB:BOOL=OFF"
-    ++ stdenv.lib.optional (zlib != null) "-DHDF5_ENABLE_Z_LIB_SUPPORT:BOOL=ON"
-    ++ stdenv.lib.optionals (gfortran != null) [
-      "-DHDF5_BUILD_FORTRAN=ON"
-      "-DHDF5_ENABLE_F2003=ON"
-  ]
-  ;
+  configureFlags = []
+    ++ optional cpp "--enable-cxx"
+    ++ optional (gfortran != null) "--enable-fortran"
+    ++ optional (szip != null) "--with-szlib=${szip}"
+    ++ optionals (mpi != null) ["--enable-parallel" "CC=${mpi}/bin/mpicc"]
+    ++ optional enableShared "--enable-shared";
+
+  patches = [./bin-mv.patch];
 
   meta = {
     description = "Data model, library, and file format for storing and managing data";
