From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] vivaldi: use fetchOneOf
Date: Sat, 15 Oct 2016 16:05:41 +0000
Message-ID: <19582.patch.cc4ce42e9dfc@nixpkgs.nixlore.dev>
In-Reply-To: <19582@nixpkgs.nixlore.dev>
References: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582/commits/cc4ce42e9dfc24b2c11acb1d8ae4e02107b5b559
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/vivaldi/default.nix   | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 8509140552ea..da99185ed903 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, zlib, libX11, libXext, libSM, libICE
+{ stdenv, fetchOneOf, zlib, libX11, libXext, libSM, libICE
 , libXfixes, libXt, libXi, libXcursor, libXScrnSaver, libXcomposite, libXdamage, libXtst, libXrandr
 , alsaLib, dbus_libs, cups, libexif, ffmpeg, systemd
 , freetype, fontconfig, libXft, libXrender, libxcb, expat, libXau, libXdmcp
@@ -10,25 +10,24 @@
 }:
 
 let
+  pname = "vivaldi";
   version = "1.4";
   build = "589.29-1";
   fullVersion = "stable_${version}.${build}";
+  baseURL = "https://downloads.vivaldi.com/stable/${pname}-${fullVersion}";
 
-  info = if stdenv.is64bit then {
-      arch = "amd64";
+in stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+
+  src = fetchOneOf stdenv.system {
+    "x86_64-linux" = {
+      url = "${baseURL}_amd64.deb";
       sha256 = "14sb58qrqnqcpkzacwnwfln558p018zargppxq21p5ic8s92v1g6";
-    } else {
-      arch = "i386";
+    };
+    "i686-linux" = {
+      url = "${baseURL}_i386.deb";
       sha256 = "0c4l9ji5xlxwzcjsrvxjkx53j76y777fj6hh7plfkkanlrfkryac";
     };
-
-in stdenv.mkDerivation rec {
-  product    = "vivaldi";
-  name       = "${product}-${version}";
-
-  src = fetchurl {
-    inherit (info) sha256;
-    url = "https://downloads.vivaldi.com/stable/${product}-${fullVersion}_${info.arch}.deb";
   };
 
   unpackPhase = ''
