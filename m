From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_6/7]_zathura=5Fps:_0.2.5_=E2=86=92_0.2.6?=
Date: Tue, 27 Mar 2018 20:01:24 +0000
Message-ID: <37932.patch.8a4793a5c82a@nixpkgs.nixlore.dev>
In-Reply-To: <37932@nixpkgs.nixlore.dev>
References: <37932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37932/commits/8a4793a5c82aaa194ae420cd17243ce6a630cd1c
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/ps/default.nix | 25 ++++++-------------
 .../misc/zathura/ps/gtkflags.patch            | 23 -----------------
 2 files changed, 8 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/misc/zathura/ps/gtkflags.patch

diff --git a/pkgs/applications/misc/zathura/ps/default.nix b/pkgs/applications/misc/zathura/ps/default.nix
index c324deb28e0a..07e4c5d715b7 100644
--- a/pkgs/applications/misc/zathura/ps/default.nix
+++ b/pkgs/applications/misc/zathura/ps/default.nix
@@ -1,29 +1,20 @@
-{ stdenv, lib, fetchurl, pkgconfig, gtk2, zathura_core, girara, libspectre, gettext }:
+{ stdenv, lib, fetchurl, meson, ninja, pkgconfig, zathura_core, girara, libspectre, gettext }:
 
 stdenv.mkDerivation rec {
-  name = "zathura-ps-0.2.5";
+  name = "zathura-ps-0.2.6";
 
   src = fetchurl {
-    url = "http://pwmt.org/projects/zathura/plugins/download/${name}.tar.gz";
-    sha256 = "1x4knqja8pw2a5cb3y2209nr3iddj1z8nwasy48v5nprj61fdxqj";
+    url = "https://pwmt.org/projects/zathura/plugins/download/${name}.tar.xz";
+    sha256 = "0wygq89nyjrjnsq7vbpidqdsirjm6iq4w2rijzwpk2f83ys8bc3y";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libspectre gettext zathura_core gtk2 girara ];
+  nativeBuildInputs = [ meson ninja pkgconfig gettext ];
+  buildInputs = [ libspectre zathura_core girara ];
 
-  patches = [ ./gtkflags.patch ];
-
-  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
-    makefileC1=$(sed -r 's/\.so/.dylib/g' Makefile)
-    makefileC2=$(echo "$makefileC1" | sed 's|-shared ''${LDFLAGS} -o $@ ''$(OBJECTS) ''${LIBS}|-Wl,-dylib_install_name,''${PLUGIN}.dylib -Wl,-bundle_loader,${zathura_core}/bin/.zathura-wrapped -bundle ''${LDFLAGS} -o $@ ''${OBJECTS} ''${LIBS}|g' )
-    echo "$makefileC2" > Makefile
-    echo "$makefileC2"
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" "PLUGINDIR=$(out)/lib" ];
+  PKG_CONFIG_ZATHURA_PLUGINDIR = "lib/zathura";
 
   meta = with lib; {
-    homepage = http://pwmt.org/projects/zathura/;
+    homepage = https://pwmt.org/projects/zathura-ps/;
     description = "A zathura PS plugin";
     longDescription = ''
       The zathura-ps plugin adds PS support to zathura by using the
diff --git a/pkgs/applications/misc/zathura/ps/gtkflags.patch b/pkgs/applications/misc/zathura/ps/gtkflags.patch
deleted file mode 100644
index 1464d2c8373b..000000000000
--- a/pkgs/applications/misc/zathura/ps/gtkflags.patch
+++ /dev/null
@@ -1,23 +0,0 @@
---- zathura-ps-0.2.5.orig/config.mk	2017-12-21 14:21:17.000000000 +0100
-+++ zathura-ps-0.2.5/config.mk	2017-12-31 01:05:17.507268817 +0100
-@@ -16,6 +16,9 @@
- DESKTOPPREFIX ?= ${PREFIX}/share/applications
- 
- # libs
-+GTK_INC ?= $(shell pkg-config --cflags gtk+-2.0)
-+GTK_LIB ?= $(shell pkg-config --libs gtk+-2.0)
-+
- CAIRO_INC ?= $(shell pkg-config --cflags cairo)
- CAIRO_LIB ?= $(shell pkg-config --libs cairo)
- 
-@@ -34,8 +37,8 @@
- PLUGINDIR = ${LIBDIR}/zathura
- endif
- 
--INCS = ${GLIB_INC} ${SPECTRE_INC} ${GIRARA_INC} ${CAIRO_INC} ${ZATHURA_INC}
--LIBS = ${GLIB_LIB} ${SPECTRE_LIB} ${GIRARA_LIB} ${CAIRO_LIB}
-+INCS = ${GLIB_INC} ${SPECTRE_INC} ${GIRARA_INC} ${CAIRO_INC} ${ZATHURA_INC} ${GTK_INC}
-+LIBS = ${GLIB_LIB} ${SPECTRE_LIB} ${GIRARA_LIB} ${CAIRO_LIB } ${GTK_LIB}
- 
- # compiler flags
- CFLAGS += -std=c11 -fPIC -pedantic -Wall -Wno-format-zero-length $(INCS)
