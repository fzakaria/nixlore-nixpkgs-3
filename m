From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spdlib: init at 3.3.0
Date: Tue, 21 Aug 2018 21:15:25 +0000
Message-ID: <45446.patch.ad75384985f9@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446/commits/ad75384985f950d6a4033c4e26d3150c1aa0ffab
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/spdlib/cmake-fixes.patch        | 42 +++++++++++++++++++
 pkgs/development/libraries/spdlib/default.nix | 38 +++++++++++++++++
 .../libraries/spdlib/remove-old-flags.patch   | 35 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/libraries/spdlib/cmake-fixes.patch
 create mode 100644 pkgs/development/libraries/spdlib/default.nix
 create mode 100644 pkgs/development/libraries/spdlib/remove-old-flags.patch

diff --git a/pkgs/development/libraries/spdlib/cmake-fixes.patch b/pkgs/development/libraries/spdlib/cmake-fixes.patch
new file mode 100644
index 000000000000..f6f8cd7a20da
--- /dev/null
+++ b/pkgs/development/libraries/spdlib/cmake-fixes.patch
@@ -0,0 +1,42 @@
+# HG changeset patch
+# User Matthew Pickering <matthewtpickering@gmail.com>
+# Date 1534545423 0
+#      Fri Aug 17 22:37:03 2018 +0000
+# Node ID c7b2e431cc4f013ac969a6eea56ccbdb6d1dbf7b
+# Parent  0e406b4f93ed01970ec3f7248c7f02b3cae82988
+Be more careful about the difference between the build and source dirs
+
+These places in the build system assumed that the build and souce direction were
+the same. They are not in general. In particular, `configure_file` treats a
+relative input path as though it's in the source directory and an output path
+as though it's in the build directory.
+
+diff -r 0e406b4f93ed -r c7b2e431cc4f CMakeLists.txt
+--- a/CMakeLists.txt	Fri Feb 23 14:07:40 2018 +0000
++++ b/CMakeLists.txt	Fri Aug 17 22:37:03 2018 +0000
+@@ -121,7 +121,7 @@
+ 
+ ###############################################################################
+ # Setup configure file
+-configure_file ( "${PROJECT_HEADER_DIR}/spd-config.h.in" "${PROJECT_HEADER_DIR}/spd/spd-config.h" )
++configure_file ( "${PROJECT_HEADER_DIR}/spd-config.h.in" "${CMAKE_SOURCE_DIR}/${PROJECT_HEADER_DIR}/spd/spd-config.h" )
+ configure_file ( "${PROJECT_TOOLS_DIR}/spd-config.in" "${PROJECT_BINARY_DIR}/spd-config" )
+ configure_file ( "${PROJECT_TOOLS_DIR}/spdbatchgen.py.in" "${PROJECT_BINARY_DIR}/spdbatchgen.py" )
+ configure_file ( "${PROJECT_TOOLS_DIR}/spdbuildmergecmd.py.in" "${PROJECT_BINARY_DIR}/spdbuildmergecmd.py" )
+@@ -405,11 +405,11 @@
+ 	install (TARGETS spdtranslate spdversion spdcopy spdstats spdmaskgen spdpmfgrd spdmccgrd spdpolygrd spdinterp spddefheight spddecomp spdlastest spdmetrics spdmerge spdsubset spdoverlap spddefrgb spdelevation spdproj spdrmnoise spdclearclass spdpffgrd spdinfo spdthin spdextract spdwarp spdprofile spddeftiles spdtileimg spdtiling spdgrdtidy spdclassify spdtsample spdsplit spdclassimg DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+ endif(SPDLIB_WITH_UTILITIES)
+ 
+-install (FILES "${PROJECT_BINARY_DIR}/spd-config" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-install (FILES "${PROJECT_BINARY_DIR}/spdbatchgen.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-install (FILES "${PROJECT_BINARY_DIR}/spdbuildmergecmd.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-install (FILES "${PROJECT_BINARY_DIR}/spdcmdgen.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+-install (FILES "${PROJECT_BINARY_DIR}/spdbuildtileextractcmd.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install (FILES "${CMAKE_BINARY_DIR}/${PROJECT_BINARY_DIR}/spd-config" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install (FILES "${CMAKE_BINARY_DIR}/${PROJECT_BINARY_DIR}/spdbatchgen.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install (FILES "${CMAKE_BINARY_DIR}/${PROJECT_BINARY_DIR}/spdbuildmergecmd.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install (FILES "${CMAKE_BINARY_DIR}/${PROJECT_BINARY_DIR}/spdcmdgen.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
++install (FILES "${CMAKE_BINARY_DIR}/${PROJECT_BINARY_DIR}/spdbuildtileextractcmd.py" DESTINATION bin PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE)
+ ###############################################################################
+ 
+ ###############################################################################
diff --git a/pkgs/development/libraries/spdlib/default.nix b/pkgs/development/libraries/spdlib/default.nix
new file mode 100644
index 000000000000..25a6ef3df8c5
--- /dev/null
+++ b/pkgs/development/libraries/spdlib/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, cmake, fetchurl
+, boost, hdf5-cpp, gdal, LAStools, xercesc, gsl, proj, cgal, LASzip, gmp
+, mpfr
+}:
+
+
+stdenv.mkDerivation rec {
+  version = "3.3.0";
+  name = "spdlib-${version}";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/petebunting/spdlib/downloads/spdlib-${version}.tar.gz";
+    sha256 = "1ixrjlaprqbzzgyg10xx175rwvscz9njs7jam293nyyvxv2m1lyy";
+  };
+
+  patches = [ ./cmake-fixes.patch ./remove-old-flags.patch ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost hdf5-cpp gdal LAStools xercesc gsl proj cgal LASzip gmp
+                  mpfr ];
+
+  enableParallelBuilding = true;
+
+#  CMAKE_CXX_FLAGS = "-std=c++11 -Wno-deprecated-declarations -Wno-unused-result";
+
+  cmakeFlags = ["-DLIBLAS_INCLUDE_DIR=${LAStools}/include/LASlib"
+                "-DLIBLAS_LIB_PATH=${LAStools}/lib/LASlib"
+               ];
+
+  meta = {
+    description = "SPDLib is a set of open source software tools for processing laser scanning data (i.e., LiDAR), including data captured from airborne and terrestrial platforms. ";
+    homepage = http://www.spdlib.org/;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.mpickering ];
+    platforms = with stdenv.lib.platforms; unix;
+  };
+}
diff --git a/pkgs/development/libraries/spdlib/remove-old-flags.patch b/pkgs/development/libraries/spdlib/remove-old-flags.patch
new file mode 100644
index 000000000000..fffd3c02ee3e
--- /dev/null
+++ b/pkgs/development/libraries/spdlib/remove-old-flags.patch
@@ -0,0 +1,35 @@
+# HG changeset patch
+# User Matthew Pickering <matthewtpickering@gmail.com>
+# Date 1534545685 0
+#      Fri Aug 17 22:41:25 2018 +0000
+# Node ID a7c8f87b57948a6fd654749e13a5a5ef3e17e4ad
+# Parent  c7b2e431cc4f013ac969a6eea56ccbdb6d1dbf7b
+Remove old recommended C++ flags
+
+diff -r c7b2e431cc4f -r a7c8f87b5794 CMakeLists.txt
+--- a/CMakeLists.txt	Fri Aug 17 22:37:03 2018 +0000
++++ b/CMakeLists.txt	Fri Aug 17 22:41:25 2018 +0000
+@@ -181,23 +181,6 @@
+         add_definitions(-DHAVE_GEOS)
+     endif()
+ 
+-else()
+-  # Recommended C++ compilation flags
+-  # -Weffc++
+-  set(SPDLIB_COMMON_CXX_FLAGS
+-	"-Wall -Wpointer-arith -Wcast-align -Wcast-qual -Wredundant-decls -Wno-long-long -DNDEBUG")
+-	#"-pedantic -ansi -Wall -Wpointer-arith -Wcast-align -Wcast-qual -Wfloat-equal -Wredundant-decls -Wno-long-long")
+-
+-  if(CMAKE_COMPILER_IS_GNUCC OR CMAKE_COMPILER_IS_GNUCXX)
+-
+-    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fPIC ${SPDLIB_COMMON_CXX_FLAGS}")
+-    if (CMAKE_COMPILER_IS_GNUCXX)
+-      set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++98")
+-    endif()
+-
+-  elseif("${CMAKE_CXX_COMPILER_ID}" MATCHES "Clang" OR "${CMAKE_CXX_COMPILER}" MATCHES "clang")
+-    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${SPDLIB_COMMON_CXX_FLAGS}")
+-  endif()
+ endif(WIN32)
+ 
+ if(APPLE)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62770ac19293..02440251b362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11814,6 +11814,8 @@ with pkgs;
 
   spatialite_tools = callPackage ../development/libraries/spatialite-tools { };
 
+  spdlib = callPackage ../development/libraries/spdlib { };
+
   spdk = callPackage ../development/libraries/spdk { };
 
   speechd = callPackage ../development/libraries/speechd { };
