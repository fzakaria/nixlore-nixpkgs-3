From: "Hamish Mackenzie" <Hamish.K.Mackenzie@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libproxy: Fix libproxy for macOS
Date: Tue, 02 Jan 2018 01:06:15 +0000
Message-ID: <33307.patch.bcad85204506@nixpkgs.nixlore.dev>
In-Reply-To: <33307@nixpkgs.nixlore.dev>
References: <33307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33307/commits/bcad85204506519fc9add5a55629ce84722ca1f6
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libproxy/default.nix            | 22 ++++++++++---
 .../libproxy/files/apple-webkit-disable.patch | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +---
 3 files changed, 51 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/libraries/libproxy/files/apple-webkit-disable.patch

diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
index 614890e929f7..377c73fae3fd 100644
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, lib, fetchFromGitHub, pkgconfig, cmake
-, dbus, networkmanager, spidermonkey_38, pcre, python2, python3 }:
+{ stdenv, lib, fetchFromGitHub, fetchpatch, pkgconfig, cmake
+, dbus, networkmanager, spidermonkey_38, pcre, python2, python3, zlib, darwin }:
 
 stdenv.mkDerivation rec {
   name = "libproxy-${version}";
@@ -12,22 +12,34 @@ stdenv.mkDerivation rec {
     sha256 = "10swd3x576pinx33iwsbd4h15fbh2snmfxzcmab4c56nb08qlbrs";
   };
 
+  patches = [ ./files/apple-webkit-disable.patch ];
+
   outputs = [ "out" "dev" ]; # to deal with propagatedBuildInputs
 
   nativeBuildInputs = [ pkgconfig cmake ];
 
-  buildInputs = [ dbus networkmanager spidermonkey_38 pcre python2 python3 ];
+  buildInputs = [ dbus pcre python2 python3 ]
+   ++ lib.optionals stdenv.isLinux [ networkmanager spidermonkey_38 ]
+   ++ lib.optionals stdenv.isDarwin [
+     zlib
+     darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  cmakeFlags = lib.optional stdenv.isLinux "-DWITH_MOZJS=ON"
+    ++ lib.optionals stdenv.isDarwin [
+      "-DWITH_WEBKIT=OFF"
+      "-DWITH_WEBKIT3=OFF"
+    ];
 
   preConfigure = ''
     cmakeFlagsArray+=(
-      "-DWITH_MOZJS=ON"
       "-DPYTHON2_SITEPKG_DIR=$out/${python2.sitePackages}"
       "-DPYTHON3_SITEPKG_DIR=$out/${python3.sitePackages}"
     )
   '';
 
   meta = with stdenv.lib; {
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.lgpl21;
     homepage = http://libproxy.github.io/libproxy/;
     description = "A library that provides automatic proxy configuration management";
diff --git a/pkgs/development/libraries/libproxy/files/apple-webkit-disable.patch b/pkgs/development/libraries/libproxy/files/apple-webkit-disable.patch
new file mode 100644
index 000000000000..66116a6dca05
--- /dev/null
+++ b/pkgs/development/libraries/libproxy/files/apple-webkit-disable.patch
@@ -0,0 +1,33 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 451e7a6..55fa956 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -28,6 +28,9 @@ include(cmake/ctest.cmk)
+ include(cmake/paths.cmk)
+ 
+ option(WITH_WEBKIT3 "Build against gtk-3 version of webkitgtk" OFF)
++if(APPLE)
++    option(WITH_WEBKIT "Build against Mac WebKit" ON)
++endif()
+ 
+ ### Subdirectories
+ # Conditionally build bundled libmodman
+diff --git a/libproxy/cmake/modules/pacrunner_webkit.cmk b/libproxy/cmake/modules/pacrunner_webkit.cmk
+index c5afcc2..2041942 100644
+--- a/libproxy/cmake/modules/pacrunner_webkit.cmk
++++ b/libproxy/cmake/modules/pacrunner_webkit.cmk
+@@ -7,9 +7,11 @@ if(WIN32)
+     include_directories("${WEBKIT_INCLUDE_DIR}")
+   endif()
+ elseif(APPLE)
+-  find_library(WEBKIT_LIBRARIES JavaScriptCore)
+-  if(WEBKIT_LIBRARIES)
+-    set(WEBKIT_FOUND 1)
++  if(WITH_WEBKIT)
++    find_library(WEBKIT_LIBRARIES JavaScriptCore)
++    if(WEBKIT_LIBRARIES)
++      set(WEBKIT_FOUND 1)
++    endif()
+   endif()
+ else()
+   if(WITH_WEBKIT3)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47834e948552..9e69cc6ec5df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9753,11 +9753,7 @@ with pkgs;
     gnused = gnused_422;
   };
 
-  libproxy = callPackage ../development/libraries/libproxy {
-    stdenv = if stdenv.isDarwin
-      then overrideCC stdenv gcc
-      else stdenv;
-  };
+  libproxy = callPackage ../development/libraries/libproxy { };
 
   libpseudo = callPackage ../development/libraries/libpseudo { };
 
