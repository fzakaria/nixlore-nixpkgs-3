From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/73] fix: cinnamon
Date: Tue, 26 Nov 2019 03:10:35 +0000
Message-ID: <74242.patch.5219f495736a@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/5219f495736a0a6aa565ad3ec02e4505d7e7f8f5
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-control-center/default.nix       |  4 ++--
 pkgs/desktops/cinnamon/cinnamon-menus/default.nix      |  9 +--------
 pkgs/desktops/cinnamon/cinnamon/default.nix            | 10 +++++-----
 3 files changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 0fa9514c95a8..9c5c0c7ab919 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, glib, gettext, cinnamon-desktop, intltool, libxslt, gtk3, libnotify,
 gnome-menus, libxml2, systemd, upower, cinnamon-settings-daemon, colord, polkit, ibus, libcanberra_gtk3, libpulseaudio, isocodes, kerberos,
-libxkbfile, cinnamon-menus }:
+libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-control-center";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
  # patches = [ ./region.patch ];
 
- buildInputs = [ gtk3 glib cinnamon-desktop libnotify cinnamon-menus ];
+ buildInputs = [ gtk3 glib cinnamon-desktop libnotify cinnamon-menus libxml2 dbus-glib systemd polkit libgnomekbd libxklavier networkmanager ];
 
  #buildInputs = [
   #  glib gtk3 cinnamon-desktop
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
index 64c5dcb1996b..378f396bfe3f 100644
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
@@ -11,16 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "0q4qj28swi2y93fj7pfil68l2cf9gmhbk6jmr8d70l54xf7sigsh";
   };
 
-  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" "-I${libxml2.dev}/include/libxml2" ];
-
-  configureFlags = [ "--with-libxml=${libxml2.dev}" ];
-
-  buildInputs = [ glib gobjectIntrospection pkgconfig libxml2 ];
+  buildInputs = [ glib gobjectIntrospection pkgconfig ];
   nativeBuildInputs = [ meson ninja wrapGAppsHook cmake ];
 
-  postPatch = ''
-  '';
-
   meta = {
     homepage = "http://cinnamon.linuxmint.com";
     description = "The cinnamon-menu library";
diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index fbd095d3bbbe..c520278b6e34 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -1,22 +1,22 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook }:
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon";
-  version = "4.2.2";
+  version = "4.4.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "${pname}";
     rev = "${version}";
-    sha256 = "1lhqvj2jy4zq3kpv4m8nvxj6w5h61i3gb934fdi04scqwwyxsny7";
+    sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
   patches = [ ./disable-docs.patch ];
 
-  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit ];
+  buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
   nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool ];
 
-  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" ];
+  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" ];
 
   # Run intltoolize to create po/Makefile.in.in
   preConfigure = ''
