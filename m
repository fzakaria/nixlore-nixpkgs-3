From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/73] feat: hooks and fixes
Date: Tue, 26 Nov 2019 03:10:24 +0000
Message-ID: <74242.patch.6c374ded33b2@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/6c374ded33b2c2000996bf467606792b079c25aa
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon-desktop/default.nix | 4 ++--
 pkgs/desktops/cinnamon/cinnamon-menus/default.nix   | 4 ++--
 pkgs/desktops/cinnamon/cinnamon/default.nix         | 4 ++--
 pkgs/desktops/cinnamon/cjs/default.nix              | 6 +++---
 pkgs/desktops/cinnamon/muffin/default.nix           | 4 ++--
 pkgs/desktops/cinnamon/xapps/default.nix            | 8 ++++----
 6 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index c07714bcd171..7e18e4f92708 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg }:
+{ fetchFromGitHub, gdk_pixbuf, gobjectIntrospection, gtk3, intltool, meson, ninja, pkgconfig, pkgs, pulseaudio, python3, stdenv, xkeyboard_config, xorg, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-desktop";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ gdk_pixbuf gobjectIntrospection gtk3 intltool pkgconfig pulseaudio xkeyboard_config xorg.libxkbfile ];
-  nativeBuildInputs = [ meson ninja python3 ];
+  nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
   postPatch = ''
     chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
index 3929223ebcdd..dfbdc3dedbd0 100644
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv }:
+{ fetchFromGitHub, glib, gobjectIntrospection, meson, ninja, pkgconfig, stdenv, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-menus";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
   buildInputs = [ glib gobjectIntrospection pkgconfig ];
-  nativeBuildInputs = [ meson ninja ];
+  nativeBuildInputs = [ meson ninja wrapGAppsHook ];
 
   postPatch = ''
   '';
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index 6861a182e8cb..c6d6d075d3d9 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -1,4 +1,4 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv }:
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   patches = [ ./disable-docs.patch ];
 
   buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 intltool json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
 
   configureFlags = "--disable-static --with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt";
 
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
index 3e1da8ea1c9e..da0c25780496 100644
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ b/pkgs/desktops/cinnamon/cjs/default.nix
@@ -1,4 +1,4 @@
-{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_60, stdenv }:
+{ autoconf-archive, autoreconfHook, dbus_glib, fetchFromGitHub, gobjectIntrospection, pkgconfig, spidermonkey_52, stdenv, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cjs";
@@ -11,6 +11,6 @@ stdenv.mkDerivation rec {
     sha256 = "1yvzvfm1z0d8ca9vk9s0gbsir0ln7mcmlbczf0hh8vzpsg7m1zk5";
   };
 
-  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_60 ];
-  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ autoconf-archive dbus_glib gobjectIntrospection pkgconfig spidermonkey_52 ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
 }
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index 73727f0f7e26..b49ff50292f7 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -1,4 +1,4 @@
-{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg }:
+{ autoreconfHook, cinnamon-desktop, fetchFromGitHub, glib, gnome3, gnome-doc-utils, gobjectIntrospection, gtk3, intltool, json-glib, libinput, libstartup_notification, libxkbcommon, libXtst, pkgconfig, stdenv, udev, xorg, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "muffin";
@@ -14,5 +14,5 @@ stdenv.mkDerivation rec {
   patches = [ ./disable-docs.patch ];
 
   buildInputs = [ cinnamon-desktop glib gobjectIntrospection gtk3 gnome3.zenity gnome-doc-utils intltool json-glib libinput libstartup_notification libxkbcommon libXtst pkgconfig udev xorg.xkeyboardconfig xorg.libxkbfile ];
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook ];
 }
diff --git a/pkgs/desktops/cinnamon/xapps/default.nix b/pkgs/desktops/cinnamon/xapps/default.nix
index 10ce3fcd2fc4..1ed62a9ebeab 100644
--- a/pkgs/desktops/cinnamon/xapps/default.nix
+++ b/pkgs/desktops/cinnamon/xapps/default.nix
@@ -1,20 +1,20 @@
-{ fetchFromGitHub, glib, gobjectIntrospection, gtk3, libgnomekbd, libxklavier, meson, ninja, pkgconfig, python3, python3Packages, stdenv, vala }:
+{ fetchFromGitHub, glib, gobjectIntrospection, gtk3, libgnomekbd, libxklavier, meson, ninja, pkgconfig, python3, python3Packages, stdenv, vala, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "xapps";
-  version = "1.4.7";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xapps";
     rev = "${version}";
-    sha256 = "0q0gjri9vqiz7aypnm7s48hq27s3619jmw6vxlf3rnn62viczp7q";
+    sha256 = "08fkypbx1j1kp3hp0y88idbj0la17hjwmw2w6f6jijwdipgwax7b";
   };
 
   patches = [ ./py-override.patch ];
 
   buildInputs = [ glib gobjectIntrospection gtk3 libgnomekbd libxklavier pkgconfig python3Packages.pygobject3 vala ];
-  nativeBuildInputs = [ meson ninja python3 ];
+  nativeBuildInputs = [ meson ninja python3 wrapGAppsHook ];
 
    mesonFlags = [
     "-Dpy-overrides-dir=${placeholder "out"}/${python3.sitePackages}/gi/overrides"
