From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use boost with python 3?
Date: Sat, 03 Nov 2018 21:57:31 +0000
Message-ID: <42791.c435624072@nixpkgs.nixlore.dev>
In-Reply-To: <42791@nixpkgs.nixlore.dev>
References: <42791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42791#issuecomment-435624072
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I figured it out.

I'm currently using 2 patches:

## Patch 1: `ceph: 13.2.0 -> 13.2.2`
```diff
commit fddf1b84307bb62eafa10edb6527c3d0597aa369
Author: Niklas Hambüchen <mail@nh2.me>
Date:   Sat Nov 3 22:11:11 2018 +0100

    ceph: 13.2.0 -> 13.2.2
    
    Also includes adding Boost 1.67 because that's the minimum version
    that this newer version of ceph supports.

diff --git a/pkgs/development/libraries/boost/1.67.nix b/pkgs/development/libraries/boost/1.67.nix
new file mode 100644
index 00000000000..e6851d4cf7d
--- /dev/null
+++ b/pkgs/development/libraries/boost/1.67.nix
@@ -0,0 +1,12 @@
+{ stdenv, callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "1.67_0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/boost/boost_1_67_0.tar.bz2";
+    # SHA256 from http://www.boost.org/users/history/version_1_67_0.html
+    sha256 = "1fmdlmkzsrd46wwk834jsi2ypxj68w2by0rfcg2pzrafk5rck116";
+  };
+
+})
diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
index 340f515c77d..0370a6eeb24 100644
--- a/pkgs/development/tools/build-managers/cmake/default.nix
+++ b/pkgs/development/tools/build-managers/cmake/default.nix
@@ -18,6 +18,14 @@ with stdenv.lib;
 
 with (
   {
+    "3.12" = {
+      minorVersion = "3";
+      sha256 = "0jhnvacjxlplgmnrzjaz91k4l04b8hi5svmp0r0pjhd766pi7gxc";
+    };
+    "3.11" = {
+      minorVersion = "4";
+      sha256 = "1xc7zwmyfa7hdarwb4hmfhhs7i5bv9q6499y93hy6zcig2glx1lg";
+    };
     "3.10" = {
       minorVersion = "2";
       sha256 = "80d0faad4ab56de07aa21a7fc692c88c4ce6156d42b0579c6962004a70a3218b";
diff --git a/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch b/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch
new file mode 100644
index 00000000000..2e6aa2893b3
--- /dev/null
+++ b/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch
@@ -0,0 +1,39 @@
+From 46c51020efe949aa53a8a76701f72d1fd55f5724 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Niklas=20Hamb=C3=BCchen?= <mail@nh2.me>
+Date: Sat, 3 Nov 2018 22:01:57 +0100
+Subject: [PATCH] Fix build on NixOS 18.03 with Boost 1.67 and Python 2.7
+
+---
+ CMakeLists.txt     | 2 +-
+ src/CMakeLists.txt | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 37cb4368f5..2b81db7316 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -594,7 +594,7 @@ set(BOOST_COMPONENTS
+ set(BOOST_HEADER_COMPONENTS container)
+ 
+ if(WITH_MGR)
+-	list(APPEND BOOST_COMPONENTS python)
++	list(APPEND BOOST_COMPONENTS python27)
+ endif()
+ if(WITH_BOOST_CONTEXT)
+   list(APPEND BOOST_COMPONENTS context coroutine)
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 0f08c2dae4..8641000c0d 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -756,7 +756,7 @@ if (WITH_MGR)
+                  $<TARGET_OBJECTS:heap_profiler_objs>)
+   target_include_directories(ceph-mgr SYSTEM PRIVATE "${PYTHON_INCLUDE_DIRS}")
+   target_link_libraries(ceph-mgr osdc client global-static ceph-common
+-      Boost::python ${MGR_PYTHON_LIBRARIES} ${BLKID_LIBRARIES} ${CMAKE_DL_LIBS} ${ALLOC_LIBS})
++      Boost::python27 ${MGR_PYTHON_LIBRARIES} ${BLKID_LIBRARIES} ${CMAKE_DL_LIBS} ${ALLOC_LIBS})
+   install(TARGETS ceph-mgr DESTINATION bin)
+ endif (WITH_MGR)
+ 
+-- 
+2.17.1
+
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index d5458b63f64..b82ce4be329 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -13,13 +13,13 @@
 }:
 
 let
-  version = "13.2.0";
+  version = "13.2.2";
   ceph-unwrapped = stdenv.mkDerivation {
     name = "ceph-unwrapped-${version}";
 
     src = fetchurl {
       url = "https://download.ceph.com/tarballs/ceph_${version}.orig.tar.gz";
-      sha256 = "0sdqzplpkha8jac00n4w1m9x7yyy3rzw1lh4dadhcz7xg91f1ays";
+      sha256 = "0h483n9iy0fkbqrhf7k0dzspwdpcaswkjwmc5n5c600fr6s1v9pk";
     };
 
     buildInputs = [
@@ -62,6 +62,8 @@ let
       ./ceph-volume-allow-loop.patch
       # TODO: remove when https://github.com/ceph/ceph/pull/20938 is merged
       ./dont-hardcode-bin-paths.patch
+      # TODO: Check if we can remove that once Boost 1.76 is generally supported
+      ./ceph-v13.2.2-boost-1.67-find-python27.patch
     ];
 
     preConfigure = ''
diff --git a/pkgs/tools/filesystems/ceph/expected-systemd-hashes b/pkgs/tools/filesystems/ceph/expected-systemd-hashes
index 10706ca30d3..a172c0833f5 100644
--- a/pkgs/tools/filesystems/ceph/expected-systemd-hashes
+++ b/pkgs/tools/filesystems/ceph/expected-systemd-hashes
@@ -15,4 +15,4 @@ c18e111fe0773f465dc40ce83b0d41d3bae99971efbb2e0835d0f49778a1ceb5  ceph-mgr@.serv
 bb4e6f66680d3680e0a2528043e1e26958f05b1cdcf3397e72b4d2ee171acb16  ceph-osd@.service.in
 42eb434208416940ac7689a0db4c2aa959b9b439c471faf605cf79dff3d9c109  ceph-radosgw@.service.in
 9d283bac369c8cde2e8d90cccefaa5a8e95e33ec6c5351741f2fb9c153691ea9  ceph-rbd-mirror@.service.in
-193497cc0e80304e3c463f7eaa2d2a797bf9b5a0c7759efc958f5c35617b74bf  rbdmap.service.in
+3e321e65542a328f9ed01da943e469505dad26229ac9f276efbe90f65d5ce365  rbdmap.service.in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6ade504851..9af050d0130 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1560,8 +1560,8 @@ with pkgs;
 
   libceph = ceph.lib;
   ceph = callPackage ../tools/filesystems/ceph {
-    boost = boost166;
-    cmake = cmake_fix_boost;
+    boost = boost167;
+    cmake = cmake_3_12;
   };
   ceph-dev = ceph;
 
@@ -7650,7 +7650,17 @@ with pkgs;
   cmake = libsForQt5.callPackage ../development/tools/build-managers/cmake {
     inherit (darwin) ps;
   };
-  
+
+  cmake_3_11 = libsForQt5.callPackage ../development/tools/build-managers/cmake {
+    inherit (darwin) ps;
+    majorVersion = "3.11";
+  };
+
+  cmake_3_12 = libsForQt5.callPackage ../development/tools/build-managers/cmake {
+    inherit (darwin) ps;
+    majorVersion = "3.12";
+  };
+
   cmake_fix_boost = libsForQt5.callPackage ../development/tools/build-managers/cmake {
     inherit (darwin) ps;
     boostFix = true;
@@ -8480,6 +8490,7 @@ with pkgs;
   boost164 = callPackage ../development/libraries/boost/1.64.nix { };
   boost165 = callPackage ../development/libraries/boost/1.65.nix { };
   boost166 = callPackage ../development/libraries/boost/1.66.nix { };
+  boost167 = callPackage ../development/libraries/boost/1.67.nix { };
   boost16x = boost166;
   boost = boost16x;
```
## Patch 2: `ceph: Switch to Python 3.6`
```diff
commit 44b3801a36998c1b8611db6339ed8ce8e52ecb83
Author: Niklas Hambüchen <mail@nh2.me>
Date:   Sat Nov 3 22:43:20 2018 +0100

    ceph: Switch to Python 3.6

diff --git a/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch b/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python36.patch
similarity index 81%
rename from pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch
rename to pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python36.patch
index 2e6aa2893b3..34f08c6113f 100644
--- a/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python27.patch
+++ b/pkgs/tools/filesystems/ceph/ceph-v13.2.2-boost-1.67-find-python36.patch
@@ -1,7 +1,7 @@
-From 46c51020efe949aa53a8a76701f72d1fd55f5724 Mon Sep 17 00:00:00 2001
+From 4ade786e46a4c2da4f41f4a77fb7d21d3c89124f Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Niklas=20Hamb=C3=BCchen?= <mail@nh2.me>
 Date: Sat, 3 Nov 2018 22:01:57 +0100
-Subject: [PATCH] Fix build on NixOS 18.03 with Boost 1.67 and Python 2.7
+Subject: [PATCH] Fix build on NixOS 18.03 with Boost 1.67 and Python 3.6
 
 ---
  CMakeLists.txt     | 2 +-
@@ -9,7 +9,7 @@ Subject: [PATCH] Fix build on NixOS 18.03 with Boost 1.67 and Python 2.7
  2 files changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 37cb4368f5..2b81db7316 100644
+index 37cb4368f5..ec8784d602 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -594,7 +594,7 @@ set(BOOST_COMPONENTS
@@ -17,12 +17,12 @@ index 37cb4368f5..2b81db7316 100644
  
  if(WITH_MGR)
 -	list(APPEND BOOST_COMPONENTS python)
-+	list(APPEND BOOST_COMPONENTS python27)
++	list(APPEND BOOST_COMPONENTS python36)
  endif()
  if(WITH_BOOST_CONTEXT)
    list(APPEND BOOST_COMPONENTS context coroutine)
 diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 0f08c2dae4..8641000c0d 100644
+index 0f08c2dae4..f666e70472 100644
 --- a/src/CMakeLists.txt
 +++ b/src/CMakeLists.txt
 @@ -756,7 +756,7 @@ if (WITH_MGR)
@@ -30,7 +30,7 @@ index 0f08c2dae4..8641000c0d 100644
    target_include_directories(ceph-mgr SYSTEM PRIVATE "${PYTHON_INCLUDE_DIRS}")
    target_link_libraries(ceph-mgr osdc client global-static ceph-common
 -      Boost::python ${MGR_PYTHON_LIBRARIES} ${BLKID_LIBRARIES} ${CMAKE_DL_LIBS} ${ALLOC_LIBS})
-+      Boost::python27 ${MGR_PYTHON_LIBRARIES} ${BLKID_LIBRARIES} ${CMAKE_DL_LIBS} ${ALLOC_LIBS})
++      Boost::python36 ${MGR_PYTHON_LIBRARIES} ${BLKID_LIBRARIES} ${CMAKE_DL_LIBS} ${ALLOC_LIBS})
    install(TARGETS ceph-mgr DESTINATION bin)
  endif (WITH_MGR)
  
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
index b82ce4be329..16b0a2f787e 100644
--- a/pkgs/tools/filesystems/ceph/default.nix
+++ b/pkgs/tools/filesystems/ceph/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, cmake, pkgconfig, makeWrapper
-, python2
-, python2Packages
+, python3
+, python3Packages
 , cunit
 , lz4
 , oathToolkit
@@ -36,7 +36,7 @@ let
       nss
       ncurses
       expat
-      boost
+      (boost.override { python = python3; })
       gperftools
       gperf
       fuse
@@ -48,10 +48,10 @@ let
     nativeBuildInputs = [
       cmake
       cunit
-      python2Packages.sphinx
-      python2Packages.cython
-      python2Packages.virtualenv
-      python2Packages.pip
+      python3Packages.sphinx
+      python3Packages.cython
+      python3Packages.virtualenv
+      python3Packages.pip
       yasm
       pkgconfig
       makeWrapper
@@ -63,7 +63,7 @@ let
       # TODO: remove when https://github.com/ceph/ceph/pull/20938 is merged
       ./dont-hardcode-bin-paths.patch
       # TODO: Check if we can remove that once Boost 1.76 is generally supported
-      ./ceph-v13.2.2-boost-1.67-find-python27.patch
+      ./ceph-v13.2.2-boost-1.67-find-python36.patch
     ];
 
     preConfigure = ''
@@ -86,6 +86,7 @@ let
     cmakeFlags = [
       "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
       "-DWITH_SYSTEM_BOOST=ON"
+      "-DWITH_PYTHON3=ON"
       "-DWITH_SYSTEMD=OFF" # We need to make custom Nix units anyway
       "-DWITH_EMBEDDED=OFF"
       "-DWITH_OPENLDAP=OFF"
@@ -119,7 +120,7 @@ let
 # do the binary wrapping in a separate derivation so that we don't need to rebuild ceph if only this changes
 in
 let
-  pythonEnv = python2.withPackages (pkgs: with pkgs; [
+  pythonEnv = python3.withPackages (pkgs: with pkgs; [
       python
       flask
       prettytable
@@ -137,10 +138,10 @@ stdenv.mkDerivation {
   name = "ceph-${version}";
 
   buildInputs = [ ceph-unwrapped ];
-  nativeBuildInputs = [ makeWrapper python2Packages.python ];
+  nativeBuildInputs = [ makeWrapper python3Packages.python ];
 
   buildCommand = let
-    extraPythonPaths = with python2Packages;
+    extraPythonPaths = with python3Packages;
       map
         (path: "$(toPythonPath ${path})")
         [ "$out"
```
This seems to build.

The important thing is the patch that uses `boost::python36` (with version number at the end!). See also [here](https://gitlab.kitware.com/cmake/cmake/commit/1673923c303c6a4184904c4c5849911feddb87e7).

Doesn't apply on current `release-18.03` because things have changed a bit there.
