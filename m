From: "Jorge Acereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf: make x11 optional, disabled on darwin
Date: Fri, 15 Mar 2019 09:05:26 +0000
Message-ID: <57683.patch.a34b886160f0@nixpkgs.nixlore.dev>
In-Reply-To: <57683@nixpkgs.nixlore.dev>
References: <57683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57683/commits/a34b886160f05f58c901a0c17f75c8088099c73b
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdk-pixbuf/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index 20f05d28bfe4..4ec221f99cb0 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchurl, fetchpatch, fixDarwinDylibNames, meson, ninja, pkgconfig, gettext, python3, libxml2, libxslt, docbook_xsl
-, docbook_xml_dtd_43, gtk-doc, glib, libtiff, libjpeg, libpng, libX11, gnome3
-, jasper, gobject-introspection, doCheck ? false, makeWrapper }:
+, docbook_xml_dtd_43, gtk-doc, glib, libtiff, libjpeg, libpng, gnome3
+, jasper, gobject-introspection, doCheck ? false, makeWrapper
+, x11Support ? !stdenv.isDarwin, libX11
+}:
 
 let
   pname = "gdk-pixbuf";
@@ -33,7 +35,7 @@ in stdenv.mkDerivation rec {
   setupHook = ./setup-hook.sh;
 
   # !!! We might want to factor out the gdk-pixbuf-xlib subpackage.
-  buildInputs = [ libX11 ];
+  buildInputs = stdenv.lib.optional x11Support [ libX11 ];
 
   nativeBuildInputs = [
     meson ninja pkgconfig gettext python3 libxml2 libxslt docbook_xsl docbook_xml_dtd_43
@@ -46,7 +48,7 @@ in stdenv.mkDerivation rec {
   mesonFlags = [
     "-Ddocs=true"
     "-Djasper=true"
-    "-Dx11=true"
+    "-Dx11=${if x11Support then "true" else "false"}"
     "-Dgir=${if gobject-introspection != null then "true" else "false"}"
   ];
 
