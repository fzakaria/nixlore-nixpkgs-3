From: "Sean Buckley" <sean.bck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vmware-horizon-client: Be more specific with function arguments
Date: Fri, 18 Jan 2019 06:47:40 +0000
Message-ID: <54260.patch.12bf2bb5f39f@nixpkgs.nixlore.dev>
In-Reply-To: <54260@nixpkgs.nixlore.dev>
References: <54260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54260/commits/12bf2bb5f39f20e1e6c558eccc18b92e18964021
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remote/vmware-horizon-client/default.nix  | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
index aa297ef1aa5f..a91c02830c43 100644
--- a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
+++ b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
@@ -1,4 +1,9 @@
-{ pkgs, stdenv, buildFHSUserEnv, fetchurl, makeDesktopItem }:
+{ stdenv, buildFHSUserEnv, fetchurl, makeDesktopItem, libxslt, atk
+, fontconfig, freetype, gdk_pixbuf, glib, gtk2, libudev0-shim, libxml2
+, pango, pixman, libX11, libXext, libXinerama, libXrandr , libXrender
+, libXtst, libXcursor, libXi, libxkbfile , libXScrnSaver, zlib
+}:
+
 let
     version = "4.10.0-11053294";
 
@@ -20,7 +25,7 @@ let
         name = "vmwareHorizonClientFiles";
         inherit version;
         src = vmwareBundle;
-        buildInputs = [ vmwareBundleUnpacker pkgs.libxslt ];
+        buildInputs = [ vmwareBundleUnpacker libxslt ];
         unpackPhase = ''
             echo '
                 ebegin(){
@@ -70,7 +75,7 @@ let
 
 in buildFHSUserEnv {
     name = "vmware-horizon-client";
-    targetPkgs = pkgs: with pkgs; [
+    targetPkgs = pkgs: [
         vmwareHorizonClientFiles
         atk
         fontconfig
@@ -82,16 +87,16 @@ in buildFHSUserEnv {
         libxml2
         pango
         pixman
-        xorg.libX11
-        xorg.libXext
-        xorg.libXinerama
-        xorg.libXrandr
-        xorg.libXrender
-        xorg.libXtst
-        xorg.libXcursor
-        xorg.libXi
-        xorg.libxkbfile
-        xorg.libXScrnSaver
+        libX11
+        libXext
+        libXinerama
+        libXrandr
+        libXrender
+        libXtst
+        libXcursor
+        libXi
+        libxkbfile
+        libXScrnSaver
         zlib
     ];
     runScript = ''${vmwareHorizonClientFiles}/bin/vmware-view_wrapper'';
