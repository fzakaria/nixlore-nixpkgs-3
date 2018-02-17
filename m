From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] pebble-sdk: Minor cleanups from PR comments
Date: Sat, 17 Feb 2018 20:26:18 +0000
Message-ID: <35083.patch.ef9e3e33bf59@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/ef9e3e33bf591bd6c279ccaf9e1989b5ceca0f6b
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/default.nix | 13 +++++-----
 .../mobile/pebblesdk/pebble-libs.nix          | 24 ++++++++++---------
 2 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
index 7401f609e1d8..cdd3d843172f 100644
--- a/pkgs/development/mobile/pebblesdk/default.nix
+++ b/pkgs/development/mobile/pebblesdk/default.nix
@@ -1,12 +1,15 @@
-{ pkgs, stdenv, lib, fetchurl, makeWrapper
-, python27, python27Packages
+{ stdenv, lib, fetchurl, makeWrapper
+, python27
 , dtc, glib, pixman, SDL, xlibs
 , nodejs, freetype, zlib }:
 
 let
   qemu-rpath = lib.makeLibraryPath [ dtc glib pixman SDL xlibs.libX11 zlib stdenv.cc.cc.lib ];
   pebble-rpath = lib.makeLibraryPath [ freetype zlib stdenv.cc.cc.lib ];
-  pebble-libs = import ./pebble-libs.nix { inherit pkgs python27Packages; };
+  pebble-libs = import ./pebble-libs.nix { inherit lib fetchurl python27; };
+  pythonEnv = (python27.withPackages (ps: with ps; builtins.attrValues pebble-libs ++
+    [ colorama httplib2 oauth2client packaging progressbar2 pyasn1 pygeoip
+      pyparsing pyqrcode requests virtualenv websocket_client wrapPython ]));
 in
 stdenv.mkDerivation rec {
   name = "pebble-sdk-${version}";
@@ -17,10 +20,6 @@ stdenv.mkDerivation rec {
     sha256 = "15yiypx9rnwyzsn4s4z1wmn1naw6mk7dpsiljmw3078ag66z1ca7";
   };
 
-  pythonEnv = (python27.withPackages (ps: with ps; builtins.attrValues pebble-libs ++
-    [ colorama httplib2 oauth2client packaging progressbar2 pyasn1 pygeoip
-      pyparsing pyqrcode requests virtualenv websocket_client wrapPython ]));
-
   buildInputs = [ makeWrapper pythonEnv ];
   # Pebble needs some extra environment variables, and the compiler needs to be
   # able to able to link against freetype and zlib.
diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index 8826e0abdb57..6ab37619f580 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -1,11 +1,12 @@
-{ pkgs, python27Packages }:
+{ lib, fetchurl, python27 }:
+
+with python27.pkgs;
 
 rec {
-  libpebble2 = python27Packages.buildPythonPackage rec {
-    name = "${pname}-${version}";
+  libpebble2 = buildPythonPackage rec {
     pname = "libpebble2";
     version = "0.0.26";
-    src = python27Packages.fetchPypi {
+    src = fetchPypi {
       inherit pname version;
       sha256 = "16n69xxma7k8mhl8birdwa0fsqvf902g08s80mjb477s4dcxrvaz";
     };
@@ -13,23 +14,24 @@ rec {
     # Tries and fails to pull in pytest-mock
     doCheck = false;
 
-    propagatedBuildInputs = with python27Packages; [ enum34 pyserial six websocket_client ];
+    propagatedBuildInputs = [ enum34 pyserial six websocket_client ];
 
-    meta = with pkgs.stdenv.lib; {
+    meta = with lib; {
       homepage = "";
       license = licenses.mit;
       description = "Library for communicating with pebbles over pebble protocol";
     };
   };
 
-  pypkjs = python27Packages.buildPythonPackage {
-    name = "pypkjs-1.0.6";
-    src = pkgs.fetchurl {
+  pypkjs = buildPythonPackage {
+    pname = "pypkjs";
+    version = "1.0.6";
+    src = fetchurl {
       url = "https://s3-us-west-2.amazonaws.com/pebble-sdk-homebrew/pypkjs-1.0.6.tar.gz";
       sha256 = "43a05fb007a65cf81f68505e94679fc21d3d31e79e17df9a1bc086ad7da9b0f3";
     };
 
-    propagatedBuildInputs = with python27Packages; [
+    propagatedBuildInputs = [
       gevent
       gevent-websocket
       greenlet
@@ -50,7 +52,7 @@ rec {
       substituteInPlace requirements.txt --replace "==" ">="
     '';
 
-    meta = with pkgs.stdenv.lib; {
+    meta = with lib; {
       homepage = "";
       license = licenses.mit;
       description = "A Pebble phone app simulator written in Python";
