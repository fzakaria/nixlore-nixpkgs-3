From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swt: 4.5 -> 4.14
Date: Fri, 13 Dec 2019 17:45:41 +0000
Message-ID: <75609.patch.31e0d833fcdb@nixpkgs.nixlore.dev>
In-Reply-To: <75609@nixpkgs.nixlore.dev>
References: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609/commits/31e0d833fcdbe720ea74b2347e9ce5e24804cb33
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove other x86 unsupported platform.
Add gtk3 as a dependency.
---
 .../libraries/java/swt/default.nix            | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
index 6eb5a1f53553..c86183bfaf2e 100644
--- a/pkgs/development/libraries/java/swt/default.nix
+++ b/pkgs/development/libraries/java/swt/default.nix
@@ -1,26 +1,25 @@
-{ stdenv, lib, fetchurl, unzip, jdk, pkgconfig, gtk2
+{ stdenv, lib, fetchurl, unzip, jdk, pkgconfig, gtk2, gtk3
 , libXt, libXtst, libXi, libGLU, libGL, webkitgtk, libsoup, xorg
 , pango, gdk-pixbuf, glib
 }:
 
 let
   platformMap = {
-    x86_64-linux =
-      { platform = "gtk-linux-x86_64";
-        sha256 = "1qq0pjll6030v4ml0hifcaaik7sx3fl7ghybfdw95vsvxafwp2ff"; };
-    i686-linux =
-      { platform = "gtk-linux-x86";
-        sha256 = "03mhzraikcs4fsz7d3h5af9pw1bbcfd6dglsvbk2ciwimy9zj30q"; };
-    x86_64-darwin =
-      { platform = "cocoa-macosx-x86_64";
-        sha256 = "00k1mfbncvyh8klgmk0891w8jwnd5niqb16j1j8yacrm2smmlb05"; };
+    x86_64-linux = {
+      platform = "gtk-linux-x86_64";
+      sha256 = "12y0x9yf3bc35blr08yda1h7cc1n26a37zakszizyx8adglxlbs4";
+    };
+    x86_64-darwin = {
+      platform = "cocoa-macosx-x86_64";
+      sha256 = "1mwra5a2x9k6gqa8azwybc813ngxcjg80jncpn083xspkxmmmv47";
+    };
   };
 
   metadata = assert platformMap ? ${stdenv.hostPlatform.system}; platformMap.${stdenv.hostPlatform.system};
 
 in stdenv.mkDerivation rec {
-  version = "4.5";
-  fullVersion = "${version}-201506032000";
+  version = "4.14";
+  fullVersion = "${version}-201912100610";
   pname = "swt";
 
   hardeningDisable = [ "format" ];
@@ -36,7 +35,7 @@ in stdenv.mkDerivation rec {
   sourceRoot = ".";
 
   nativeBuildInputs = [ unzip pkgconfig ];
-  buildInputs = [ jdk gtk2 libXt libXtst libXi libGLU libGL webkitgtk libsoup ];
+  buildInputs = [ jdk gtk2 gtk3 libXt libXtst libXi libGLU libGL webkitgtk libsoup ];
 
   NIX_LFLAGS = (map (x: "-L${lib.getLib x}/lib") [ xorg.libX11 pango gdk-pixbuf glib ]) ++
     [ "-lX11" "-lpango-1.0" "-lgdk_pixbuf-2.0" "-lglib-2.0" ];
