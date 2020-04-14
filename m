From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] wpsoffice: apply nixpkgs-fmt, sort alphabetically
Date: Tue, 14 Apr 2020 10:04:00 +0000
Message-ID: <85211.patch.b596ae23ab99@nixpkgs.nixlore.dev>
In-Reply-To: <85211@nixpkgs.nixlore.dev>
References: <85211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85211/commits/b596ae23ab9944d6bf249ed58e0f31d60e5effd0
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/wpsoffice/default.nix | 70 ++++++++++++-------
 1 file changed, 45 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index 68ef8f61d66e..0b356bdfadeb 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -1,9 +1,30 @@
-{ stdenv, fetchurl
-, libX11, glib, xorg, fontconfig, freetype
-, zlib, libpng12, libICE, libXrender, cups
-, alsaLib, atk, cairo, dbus, expat
-, gdk-pixbuf, gtk2-x11, lzma, pango, zotero
-, sqlite, libuuid, qt5, dpkg }:
+{ stdenv
+, fetchurl
+, alsaLib
+, atk
+, cairo
+, cups
+, dbus
+, dpkg
+, expat
+, fontconfig
+, freetype
+, gdk-pixbuf
+, glib
+, gtk2-x11
+, libICE
+, libX11
+, libXrender
+, libpng12
+, libuuid
+, lzma
+, pango
+, qt5
+, sqlite
+, xorg
+, zlib
+, zotero
+}:
 
 stdenv.mkDerivation rec{
   pname = "wpsoffice";
@@ -28,40 +49,39 @@ stdenv.mkDerivation rec{
   };
 
   libPath = with xorg; stdenv.lib.makeLibraryPath [
-    libX11
-    libpng12
-    glib
-    libSM
-    libXext
-    fontconfig
-    zlib
-    freetype
-    libICE
-    cups
-    libXrender
-    libxcb
-
     alsaLib
     atk
     cairo
+    cups
     dbus.daemon.lib
     expat
+    fontconfig
     fontconfig.lib
+    freetype
     gdk-pixbuf
+    glib
     gtk2-x11
-    lzma
-    pango
-    zotero
-    sqlite
-    libuuid
+    libICE
+    libSM
+    libX11
+    libXScrnSaver
     libXcomposite
     libXcursor
     libXdamage
+    libXext
     libXfixes
     libXi
     libXrandr
-    libXScrnSaver
+    libXrender
     libXtst
+    libpng12
+    libuuid
+    libxcb
+    lzma
+    pango
+    sqlite
+    zlib
+    zotero
   ];
 
   dontPatchELF = true;
