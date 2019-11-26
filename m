From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/73] fix: confFixPhase => postPatch & gobjectIntrospection alias fix
Date: Tue, 26 Nov 2019 03:10:54 +0000
Message-ID: <74242.patch.362b7be8f0f6@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/362b7be8f0f65e5c980c8ffef685cfa72952de33
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix         | 7 +------
 pkgs/desktops/cinnamon/cinnamon-control-center/default.nix | 4 +---
 pkgs/desktops/cinnamon/cinnamon-desktop/default.nix        | 6 +++---
 pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix    | 6 ++----
 4 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 2bfb3897414d..2a6652e83f3d 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -14,12 +14,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc ];
 
-  preConfigurePhases = "confFixPhase";
-
-  confFixPhase = ''
-    patchShebangs ./autogen.sh
-    '';
-
   autoreconfPhase = ''
     GTK_DOC_CHECK=false NOCONFIGURE=1 bash ./autogen.sh
     '';
@@ -29,5 +23,6 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace src/Makefile.am \
       --replace "\$(libdir)/muffin" "${muffin}/lib/muffin"
+    patchShebangs autogen.sh
   '';
 }
diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index a215f41fc781..4e4860f6095e 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -27,14 +27,12 @@ stdenv.mkDerivation rec {
   #  polkit ibus libcanberra_gtk3 libpulseaudio
   #  isocodes kerberos libxkbfile ];
 
-  preConfigurePhases = "confFixPhase";
-
   /* ./panels/datetime/test-timezone.c:4:#define TZ_DIR "/usr/share/zoneinfo/"
   ./panels/datetime/tz.h:32:#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
   ./panels/datetime/tz.h:34:#  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab" */
 
 
-  confFixPhase = ''
+  postPatch = ''
     patchShebangs ./autogen.sh
     sed 's|TZ_DIR "/usr/share/zoneinfo/"|TZ_DIR "${tzdata}/share/zoneinfo/"|g' -i ./panels/datetime/test-timezone.c
     sed 's|TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"|TZ_DATA_FILE "${tzdata}/share/zoneinfo/zone.tab"|g' -i ./panels/datetime/tz.h
diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index bc63be0dba67..8a4b23db8f40 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg, wrapGAppsHook }:
+{ fetchFromGitHub, gdk_pixbuf, gobject-introspection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-desktop";
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "0bjqv3n417azjs2m1hlml6kw0rkax2fr22ym12n4l55fx3kl60p9";
   };
 
-  buildInputs = [ gdk_pixbuf gobjectIntrospection gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
-  nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
+  buildInputs = [ gdk_pixbuf gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
+  nativeBuildInputs = [ meson gobject-introspection ninja python3 wrapGAppsHook ];
 
   postPatch = ''
     chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
diff --git a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
index 077c719f11c1..a1ce0082ce55 100644
--- a/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-screensaver/default.nix
@@ -17,10 +17,8 @@ stdenv.mkDerivation rec {
 
  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
-  preConfigurePhases = "confFixPhase";
-
-  confFixPhase = ''
-    patchShebangs ./autogen.sh
+  postPatch = ''
+    patchShebangs autogen.sh
     '';
 
   autoreconfPhase = ''
