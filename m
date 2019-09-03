From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] deepin.deeping-wm: absolute path in wayland desktop file
Date: Tue, 03 Sep 2019 23:23:04 +0000
Message-ID: <68035.patch.f10b1650519b@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035/commits/f10b1650519bb963c9241059105febdf82750100
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/deepin-wm/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/deepin/deepin-wm/default.nix b/pkgs/desktops/deepin/deepin-wm/default.nix
index 986bee2f0dd2..299bc8a4c2e6 100644
--- a/pkgs/desktops/deepin/deepin-wm/default.nix
+++ b/pkgs/desktops/deepin/deepin-wm/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, pkgconfig, intltool, libtool, vala, gnome3,
   dbus, bamf, clutter-gtk, pantheon, libgee, libcanberra-gtk3,
   libwnck3, deepin-menu, deepin-mutter, deepin-wallpapers,
-  deepin-desktop-schemas, wrapGAppsHook, deepin }:
+  deepin-desktop-schemas, wrapGAppsHook, desktopFileHook, deepin }:
 
 stdenv.mkDerivation rec {
   name = "${pname}-${version}";
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     gnome3.gnome-common
     wrapGAppsHook
     deepin.setupHook
+    desktopFileHook
   ];
 
   buildInputs = [
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     libgee
     libwnck3
     pantheon.granite
+    pantheon.gala
   ];
 
   postPatch = ''
@@ -46,10 +48,6 @@ stdenv.mkDerivation rec {
     # fix background path
     fixPath ${deepin-wallpapers} /usr/share/backgrounds src/Background/BackgroundSource.vala
     sed -i 's|default_background.jpg|deepin/desktop.jpg|' src/Background/BackgroundSource.vala
-
-    # fix executable paths in desktop files
-    sed -i -e "s,Exec=dbus-send,Exec=${dbus}/bin/dbus-send," data/gala-multitaskingview.desktop.in
-    sed -i -e "s,Exec=deepin-wm,Exec=$out/bin/deepin-wm," data/gala.desktop
   '';
 
   NIX_CFLAGS_COMPILE = "-DWNCK_I_KNOW_THIS_IS_UNSTABLE";
