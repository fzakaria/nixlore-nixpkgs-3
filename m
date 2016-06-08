From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] io: 2013.12.04 -> 2015.11.11
Date: Wed, 08 Jun 2016 08:00:00 +0000
Message-ID: <16061.patch.c860de987d5e@nixpkgs.nixlore.dev>
In-Reply-To: <16061@nixpkgs.nixlore.dev>
References: <16061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16061/commits/c860de987d5eb97a2c8d41e9e1a311c3cf988988
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating IO language to latest version
---
 pkgs/development/interpreters/io/default.nix | 48 ++++++++++++++------
 1 file changed, 34 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/io/default.nix b/pkgs/development/interpreters/io/default.nix
index 4f4880aaca72..8ed50b886876 100644
--- a/pkgs/development/interpreters/io/default.nix
+++ b/pkgs/development/interpreters/io/default.nix
@@ -1,32 +1,52 @@
-{ stdenv, fetchurl, cmake, zlib, sqlite, gmp, libffi, cairo, ncurses,
-  freetype, mesa, libpng, libtiff, libjpeg, readline, libsndfile, libxml2,
-  freeglut, libsamplerate, pcre, libevent, libedit, yajl,
-  python, openssl, glfw
+{ stdenv, fetchFromGitHub, cmake, zlib, sqlite, gmp, libffi, cairo,
+  ncurses, freetype, mesa, libpng, libtiff, libjpeg, readline, libsndfile,
+  libxml2, freeglut, libsamplerate, pcre, libevent, libedit, yajl,
+  python3, openssl, glfw, pkgconfig, libpthreadstubs, libXdmcp, libmemcached
 }:
 
 stdenv.mkDerivation {
-  name = "io-2013.12.04";
-  src = fetchurl {
-    url = http://github.com/stevedekorte/io/tarball/2013.12.04;
-    name = "io-2013.12.04.tar.gz";
-    sha256 = "0kvwr32xdpcr32rnv301xr5l89185dsisbj4v465m68isas0gjm5";
+  name = "io-2015.11.11";
+  src = fetchFromGitHub {
+    owner = "stevedekorte";
+    repo = "io";
+    rev = "1fc725e0a8635e2679cbb20521f4334c25273caa";
+    sha256 = "0ll2kd72zy8vf29sy0nnx3awk7nywpwpv21rvninjjaqkygrc0qw";
   };
 
   buildInputs = [
-    cmake zlib sqlite gmp libffi cairo ncurses freetype mesa
-    libpng libtiff libjpeg readline libsndfile libxml2
+    cmake zlib sqlite gmp libffi cairo ncurses freetype
+    mesa libpng libtiff libjpeg readline libsndfile libxml2
     freeglut libsamplerate pcre libevent libedit yajl
+    pkgconfig glfw openssl libpthreadstubs libXdmcp
+    libmemcached python3
   ];
 
+  configurePhase=''
+  # The Addon generation (AsyncRequest and a others checked) seems to have
+  # trouble with building on Virtual machines. Disabling them until it
+  # can be fully investigated.
+  sed -ie \
+        "s/add_subdirectory(addons)/#add_subdirectory(addons)/g" \
+        CMakeLists.txt
+  mkdir build
+  cd build
+  cmake  -DCMAKE_INSTALL_PREFIX="$out" ..
+  '';
+
+  installPhase=''
+  make install
+  '';
+
   # for gcc5; c11 inline semantics breaks the build
   NIX_CFLAGS_COMPILE = "-fgnu89-inline";
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Io programming language";
-    maintainers = with stdenv.lib.maintainers; [
+    maintainers = with maintainers; [
       raskin
       z77z
+      vrthra
     ];
-    platforms = stdenv.lib.platforms.linux;
+    platforms = platforms.linux;
   };
 }
