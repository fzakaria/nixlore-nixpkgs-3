From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/73] fix: cinnamon build
Date: Tue, 26 Nov 2019 03:10:41 +0000
Message-ID: <74242.patch.c267e768e8b6@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/c267e768e8b6155138b34c17082982d0771e9a8c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/cinnamon/default.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon/default.nix b/pkgs/desktops/cinnamon/cinnamon/default.nix
index c520278b6e34..0436b7097505 100644
--- a/pkgs/desktops/cinnamon/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon/default.nix
@@ -1,4 +1,4 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2 }:
+{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus_glib, fetchFromGitHub, gdk_pixbuf, glib, gobjectIntrospection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon";
@@ -11,12 +11,22 @@ stdenv.mkDerivation rec {
     sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
-  patches = [ ./disable-docs.patch ];
+  # patches = [ ./disable-docs.patch ];
 
   buildInputs = [ atk cacert cinnamon-desktop cinnamon-menus cjs dbus_glib gdk_pixbuf glib gobjectIntrospection gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
-  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool ];
+  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc ];
 
-  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" ];
+  preConfigurePhases = "confFixPhase";
+
+  confFixPhase = ''
+    patchShebangs ./autogen.sh
+    '';
+
+  autoreconfPhase = ''
+    GTK_DOC_CHECK=false NOCONFIGURE=1 bash ./autogen.sh
+    '';
+
+  configureFlags = [ "--disable-static" "--with-ca-certificates=${cacert}/etc/ssl/certs/ca-bundle.crt" "--with-libxml=${libxml2.dev}/include/libxml2" "--enable-gtk-doc=no" ];
 
   # Run intltoolize to create po/Makefile.in.in
   preConfigure = ''
