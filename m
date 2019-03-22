From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 22 Mar 2019 15:19:43 +0000
Message-ID: <57027.c475661625@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-475661625
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the following pointed me to [librsvg@15410374b10bf3f276ae55aa6522444e9a842c39](https://gitlab.gnome.org/GNOME/librsvg/commit/15410374b10bf3f276ae55aa6522444e9a842c39) but that does not seem to be right. Perhaps I missed something?
```ShellSession
$ cat bisect.sh
#!/usr/bin/env bash
nix-build ~/Projects/nixpkgs/rsvg-render-fail.nix
$ git bisect start master 2.44.11
Bisecting: a merge base must be tested
[b4ab2aaacbc711a2f8a7a896b9035acb99c6fd97] Do not assert if we ask dimensions of a file with no ink box
$ git bisect run ./bisect.sh
```
```patch
diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index b0dd4cb685c..718fa2b1440 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
+{ lib, stdenv, fetchurl, automake, autoconf, libtool, gtk-doc, pkgconfig, glib, gdk_pixbuf, pango, cairo, libxml2, libgsf
 , bzip2, libcroco, libintl, darwin, rust, gnome3
 , withGTK ? false, gtk3 ? null
 , vala, gobject-introspection }:
@@ -10,10 +10,7 @@ in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "001phhq3dd9i6mkbjnmw468vjlqvs1330nwdzldy1rcgc3f74230";
-  };
+  src = /home/jtojnar/librsvg;
 
   outputs = [ "out" "dev" "installedTests" ];
 
@@ -21,7 +18,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [ glib gdk_pixbuf cairo ] ++ lib.optional withGTK gtk3;
 
-  nativeBuildInputs = [ pkgconfig rust.rustc rust.cargo vala gobject-introspection ]
+  nativeBuildInputs = [ automake autoconf libtool gtk-doc pkgconfig rust.rustc rust.cargo vala gobject-introspection ]
     ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
       ApplicationServices
     ]);
@@ -41,6 +38,12 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE
     = stdenv.lib.optionalString stdenv.isDarwin "-I${cairo.dev}/include/cairo";
 
+  preConfigure = ''
+    export HOME=$TEMPDIR
+    patchShebangs ./autogen.sh
+    NOCONFIGURE=1 ./autogen.sh
+  '';
+
   # It wants to add loaders and update the loaders.cache in gdk-pixbuf
   # Patching the Makefiles to it creates rsvg specific loaders and the
   # relevant loader.cache here.
diff --git a/rsvg-render-fail.nix b/rsvg-render-fail.nix
new file mode 100644
index 00000000000..bffde8ca2f2
--- /dev/null
+++ b/rsvg-render-fail.nix
@@ -0,0 +1,15 @@
+let
+  nixpkgs = import <nixpkgs> {};
+in
+with nixpkgs.pkgs;
+
+runCommand "rsvg-convert-test" {
+  nativeBuildInputs = [ librsvg ];
+} ''
+  mkdir -p $out
+  cp ${uim.src}/pixmaps/{uim-gray.png,im_subst.svg} .
+  # export XDG_DATA_DIRS="${shared-mime-info}/share"
+  export RSVG_LOG=1
+  export G_MESSAGES_DEBUG=all
+  rsvg-convert -w 48 -h 48 -f png im_subst.svg -o $out/uim-dict.png
+''
```
