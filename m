From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/73] fix: remove another alias
Date: Tue, 26 Nov 2019 03:11:05 +0000
Message-ID: <74242.patch.d23fe88e3658@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/d23fe88e3658c9df43fd6dc0d3ed5dbd7c427679
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-common/default.nix  | 4 ++--
 pkgs/desktops/cinnamon/cinnamon-desktop/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index a30a01c3d1a9..db2a355f1c92 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -1,4 +1,4 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus-glib, fetchFromGitHub, gdk_pixbuf, glib, gobject-introspection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2 }:
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus-glib, fetchFromGitHub, gdk-pixbuf, glib, gobject-introspection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
-  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus-glib gdk_pixbuf glib gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
+  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus-glib gdk-pixbuf glib gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc gobject-introspection ];
 
   autoreconfPhase = ''
diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index 5a69b7ca20d6..c089658980b2 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, gdk_pixbuf, gobject-introspection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg, wrapGAppsHook }:
+{ fetchFromGitHub, gdk-pixbuf, gobject-introspection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-desktop";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "17hb8gkb9pfj56ckva5g4x83yvmdv7hvpidxjsdf79dw6pabr5rg";
   };
 
-  buildInputs = [ gdk_pixbuf gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
+  buildInputs = [ gdk-pixbuf gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
   nativeBuildInputs = [ meson gobject-introspection ninja python3 wrapGAppsHook ];
 
   postPatch = ''
