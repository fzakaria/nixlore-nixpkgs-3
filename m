From: "Nicolas Dudebout" <nicolas.dudebout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] emacs: create nativeBuildInputs
Date: Sun, 18 Sep 2016 14:34:55 +0000
Message-ID: <18730.patch.a663dc81b9a5@nixpkgs.nixlore.dev>
In-Reply-To: <18730@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730/commits/a663dc81b9a57ae86d13530ca56622de6434a125
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the buildInputs list into buildInputs and nativeBuildInputs.

Make some of the nativeBuildInputs only required if the derivation is
built directly from the repository, as opposed to, from a tarballed
release. Similarly, only run autogen.sh in this case.

Make the cleanup of .elc files only required if the derivation is built
from a local directory. Move that step into preConfigure for symmetry
with the optional autogen.sh run.
---
 pkgs/applications/editors/emacs/default.nix | 27 ++++++++++-----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
index e97a3db02f4a..21dbaccf027e 100644
--- a/pkgs/applications/editors/emacs/default.nix
+++ b/pkgs/applications/editors/emacs/default.nix
@@ -1,12 +1,13 @@
 { stdenv, lib, fetchurl, ncurses, xlibsWrapper, libXaw, libXpm, Xaw3d
 , pkgconfig, gettext, libXft, dbus, libpng, libjpeg, libungif
-, libtiff, librsvg, texinfo, gconf, libxml2, imagemagick, gnutls
+, libtiff, librsvg, gconf, libxml2, imagemagick, gnutls
 , alsaLib, cairo, acl, gpm, AppKit, CoreWLAN, Kerberos, GSS, ImageIO
-, autoconf, automake
 , withX ? !stdenv.isDarwin
 , withGTK2 ? true, gtk2 ? null
 , withGTK3 ? false, gtk3 ? null
 , withXwidgets ? false, webkitgtk24x ? null, wrapGAppsHook ? null, glib_networking ? null
+, srcRepo ? false, autoconf ? null, automake ? null, texinfo ? null
+, srcLocal ? false
 }:
 
 assert (libXft != null) -> libpng != null;      # probably a bug
@@ -33,14 +34,11 @@ stdenv.mkDerivation rec {
 
   patches = lib.optional stdenv.isDarwin ./at-fdcwd.patch;
 
-  postPatch = ''
-    substituteInPlace lisp/international/mule-cmds.el \
-      --replace "/usr/share/locale" "${gettext}/share/locale"
-  '';
+  nativeBuildInputs = [ pkgconfig ]
+    ++ lib.optionals srcRepo [ autoconf automake texinfo ];
 
   buildInputs =
-    [ ncurses gconf libxml2 gnutls alsaLib pkgconfig texinfo acl gpm gettext
-      autoconf automake ]
+    [ ncurses gconf libxml2 gnutls alsaLib acl gpm gettext ]
     ++ lib.optional stdenv.isLinux dbus
     ++ lib.optionals withX
       [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg libungif libtiff librsvg libXft
@@ -63,18 +61,19 @@ stdenv.mkDerivation rec {
              "--with-gif=no" "--with-tiff=no" ])
     ++ lib.optional withXwidgets "--with-xwidgets";
 
-  preConfigure = ''
+  preConfigure = lib.optionalString srcRepo ''
     ./autogen.sh
+  '' + lib.optionalString srcLocal ''
+    find . -name '*.elc' -delete
+  '' + ''
+    substituteInPlace lisp/international/mule-cmds.el \
+      --replace /usr/share/locale ${gettext}/share/locale
 
-    for i in Makefile.in src/Makefile.in lib-src/Makefile.in leim/Makefile.in; do
+    for i in Makefile.in {src,lib-src,leim}/Makefile.in; do
         substituteInPlace $i --replace /bin/pwd pwd
     done
   '';
 
-  preBuild = ''
-    find . -name '*.elc' -delete
-  '';
-
   postInstall = ''
     mkdir -p $out/share/emacs/site-lisp/
     cp ${./site-start.el} $out/share/emacs/site-lisp/site-start.el
