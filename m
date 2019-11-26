From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/73] fix: cinnamon-screensaver deps
Date: Tue, 26 Nov 2019 03:11:12 +0000
Message-ID: <74242.patch.20b4e8b2f810@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/20b4e8b2f810a1f5dcc77ee81afd9030949b2c18
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-common/default.nix      | 58 ++++++++++++++++++-
 1 file changed, 55 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
index 367df0ffafab..63ff96485776 100644
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
@@ -1,4 +1,30 @@
-{ atk, autoreconfHook, cacert, cinnamon-desktop, cinnamon-menus, cjs, dbus-glib, fetchFromGitHub, gdk-pixbuf, glib, gobject-introspection, gtk3, intltool, json-glib, libcroco, libsoup, libstartup_notification, libXtst, muffin, networkmanager, pkgconfig, polkit, stdenv, wrapGAppsHook, libxml2, gnome2, python3 }:
+{ atk,
+  autoreconfHook,
+  cacert,
+  cinnamon-desktop,
+  cinnamon-menus,
+  cjs,
+  dbus-glib,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  gobject-introspection,
+  gtk3,
+  intltool,
+  json-glib,
+  libcroco,
+  libsoup,
+  libstartup_notification,
+  libXtst,
+  muffin,
+  networkmanager,
+  pkgconfig,
+  polkit,
+  stdenv,
+  wrapGAppsHook,
+  libxml2,
+  gnome2,
+  python3 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-common";
@@ -11,8 +37,34 @@ stdenv.mkDerivation rec {
     sha256 = "0sv7nqd1l6c727qj30dcgdkvfh1wxpszpgmbdyh58ilmc8xklnqd";
   };
 
-  buildInputs = [ (python3.withPackages (pp: with pp; [ setproctitle ])) atk cacert cinnamon-desktop cinnamon-menus cjs dbus-glib gdk-pixbuf glib gtk3 json-glib libcroco libsoup libstartup_notification libXtst muffin networkmanager pkgconfig polkit libxml2 ];
-  nativeBuildInputs = [ autoreconfHook wrapGAppsHook intltool gnome2.gtkdoc gobject-introspection ];
+  buildInputs = [ # TODO: review if we really need this all
+    (python3.withPackages (pp: with pp; [ setproctitle pygobject3 ]))
+    atk
+    cacert
+    cinnamon-desktop
+    cinnamon-menus
+    cjs
+    dbus-glib
+    gdk-pixbuf
+    glib
+    gtk3
+    json-glib
+    libcroco
+    libsoup
+    libstartup_notification
+    libXtst muffin
+    networkmanager
+    pkgconfig
+    polkit
+    libxml2
+  ];
+  nativeBuildInputs = [
+    autoreconfHook
+    wrapGAppsHook
+    intltool
+    gnome2.gtkdoc
+    gobject-introspection
+  ];
 
   autoreconfPhase = ''
     GTK_DOC_CHECK=false NOCONFIGURE=1 bash ./autogen.sh
