From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/73] feat: fixesnstuff
Date: Tue, 26 Nov 2019 03:10:25 +0000
Message-ID: <74242.patch.e8b03dce8200@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/e8b03dce820066658c15e56206efe90982d9f2e1
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-desktop/default.nix     | 16 ++++++++
 .../cinnamon/cinnamon-session/default.nix     |  8 ++++
 .../cinnamon-settings-daemon/default.nix      | 10 +++++
 pkgs/desktops/cinnamon/cjs/default.nix        | 17 +++++++++
 pkgs/desktops/cinnamon/muffin/default.nix     | 30 +++++++++++++--
 pkgs/desktops/cinnamon/muffin/egl.patch       | 37 +++++++++++++++++++
 pkgs/desktops/cinnamon/xapps/default.nix      | 14 ++++++-
 7 files changed, 126 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/desktops/cinnamon/muffin/egl.patch

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index 7e18e4f92708..23b29f98ff6a 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -18,4 +18,20 @@ stdenv.mkDerivation rec {
     chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
     patchShebangs install-scripts/meson_install_schemas.py
   '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "Library and data for various Cinnamon modules";
+
+    longDescription = ''
+       The libcinnamon-desktop library provides API shared by several applications
+       on the desktop, but that cannot live in the platform for various
+       reasons. There is no API or ABI guarantee, although we are doing our
+       best to provide stability. Documentation for the API is available with
+       gtk-doc.
+    '';
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
index 758f11992a07..4fa29c8ec5b0 100644
--- a/pkgs/desktops/cinnamon/cinnamon-session/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
@@ -36,4 +36,12 @@ stdenv.mkDerivation rec {
         --suffix XDG_DATA_DIRS : "${cinnamon-settings-daemon}/etc/xdg"
     done
   '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "The cinnamon session files" ;
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
index ba1c04fc60c9..e80282d93e69 100644
--- a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
@@ -21,4 +21,14 @@ stdenv.mkDerivation rec {
       wrapProgram "$f" --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
     done
   '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "The cinnamon settings daemon" ;
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+
+    broken = true;
+  };
 }
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index da0c25780496..97f8f88e0a75 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -13,4 +13,21 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_52 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    description = "JavaScript bindings for Cinnamon" ;
+
+    longDescription = ''
+       This module contains JavaScript bindings based on gobject-introspection.
+
+       Because JavaScript is pretty free-form, consistent coding style and unit tests
+       are critical to give it some structure and keep it readable.
+       We propose that all GNOME usage of JavaScript conform to the style guide
+       in doc/Style_Guide.txt to help keep things sane.
+    '';
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index b49ff50292f7..05cb6b0cf11b 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -1,18 +1,40 @@
-{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg, wrapGAppsHook }:
+{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, fetchpatch, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "muffin";
-  version = "4.2.1";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "muffin";
     rev = "${version}";
-    sha256 = "07z36hir0kahifmvv3kpjb7bbjz1xwkp7rgrzl84fj5bgczsydf6";
+    sha256 = "1aijl08pmjc79g76y0f36b04ia45bszw1r4lsnpjbbi72nabj2v1";
   };
 
-  patches = [ ./disable-docs.patch ];
+  /* cogl-texture-2d.c:432:43: error: 'EGL_WAYLAND_BUFFER_WL' undeclared (first use in this function); did you mean 'EGL_TRIPLE_BUFFER_NV'?
+                                             EGL_WAYLAND_BUFFER_WL,
+                                             ^~~~~~~~~~~~~~~~~~~~~
+                                             EGL_TRIPLE_BUFFER_NV
+
+  https://bugs.gentoo.org/698736 - Muffin is a mutter fork, so patch _should_ apply  */
+
+  patches = [
+    #(fetchpatch {
+    #  url = "https://698736.bugs.gentoo.org/attachment.cgi?id=594588";
+    #  sha256 = "f042267b05bec579da0697e4906048af928093a9b3cddc937c63defde627f2d5";
+    #})
+    ./egl.patch
+    ./disable-docs.patch
+  ];
 
   buildInputs = [ cinnamon-desktop glib gobjectIntrospection gtk3 gnome3.zenity gnome-doc-utils intltool json-glib libinput libstartup_notification libxkbcommon libXtst pkgconfig udev xorg.xkeyboardconfig xorg.libxkbfile ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    # description = "The cinnamon session files" ;
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
diff --git a/pkgs/desktops/cinnamon/muffin/egl.patch b/pkgs/desktops/cinnamon/muffin/egl.patch
new file mode 100644
index 000000000000..15cdeda8da96
--- /dev/null
+++ b/pkgs/desktops/cinnamon/muffin/egl.patch
@@ -0,0 +1,37 @@
+From bf4b6471b7dc1b73e9d6b9fdfec8aa403c510794 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Tue, 26 Nov 2019 11:44:04 +0100
+Subject: [PATCH] fix: cogl-texture-2d.c:432:43: error: 'EGL_WAYLAND_BUFFER_WL'
+ undeclared (first use in this function); did you mean 'EGL_TRIPLE_BUFFER_NV'?
+
+---
+ cogl/configure.ac | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/cogl/configure.ac b/cogl/configure.ac
+index b06677a..120505e 100644
+--- a/cogl/configure.ac
++++ b/cogl/configure.ac
+@@ -487,7 +487,8 @@ AS_IF([test "x$enable_gles1" = "xyes"],
+ 
+             AC_CHECK_HEADERS([EGL/eglext.h],
+                              [COGL_EGL_INCLUDES="$COGL_EGL_INCLUDE
+-#include <EGL/eglext.h>"],
++#include <EGL/eglext.h>
++#include <EGL/eglmesaext.h>"],
+                              [],
+                              [$COGL_EGL_INCLUDES])
+ 
+@@ -759,7 +760,8 @@ AS_IF([test "x$NEED_EGL" = "xyes" && test "x$EGL_CHECKED" != "xyes"],
+           )
+ 
+         COGL_EGL_INCLUDES="#include <EGL/egl.h>
+-#include <EGL/eglext.h>"
++#include <EGL/eglext.h>
++#include <EGL/eglmesaext.h>"
+         AC_SUBST([COGL_EGL_INCLUDES])
+       ])
+ 
+-- 
+2.20.1
+
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 1ed62a9ebeab..72630789eaab 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -11,9 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "08fkypbx1j1kp3hp0y88idbj0la17hjwmw2w6f6jijwdipgwax7b";
   };
 
-  patches = [ ./py-override.patch ];
+  patches = [
+    ./py-override.patch
+  ];
 
-  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
+  buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala wayland ];
   nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
    mesonFlags = [
@@ -28,4 +30,12 @@ stdenv.mkDerivation rec {
     substituteInPlace files/meson.build \
       --replace "'/'" "'$prefix/'"
   '';
+
+  meta = {
+    homepage = "http://cinnamon.linuxmint.com";
+    # description = "The cinnamon session files" ;
+
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.mkg20001 ];
+  };
 }
