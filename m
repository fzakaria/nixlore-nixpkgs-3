From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/73] fix: finally fix cinnamon control center
Date: Tue, 26 Nov 2019 03:10:40 +0000
Message-ID: <74242.patch.3847c08baede@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/3847c08baede1a32c6099907bac7f244fa9cabf9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-control-center/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 38665efb13d7..0dc6e46a4dd1 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, glib, gettext, cinnamon-desktop, intltool, libxslt, gtk3, libnotify,
 gnome-menus, libxml2, systemd, upower, cinnamon-settings-daemon, colord, polkit, ibus, libcanberra_gtk3, libpulseaudio, isocodes, kerberos,
-libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager, libwacom, gnome3 }:
+libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager, libwacom, gnome3, libtool, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-control-center";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   # TODO: fix network manager integration
- configureFlags = [ "--enable-systemd" "--disable-update-mimedb" "--disable-networkmanager" "--disable-modemmanager" ];
+ configureFlags = [ "--enable-systemd" "--disable-networkmanager" "--disable-modemmanager" ];
 
  # patches = [ ./region.patch ];
 
@@ -27,7 +27,17 @@ stdenv.mkDerivation rec {
   #  polkit ibus libcanberra_gtk3 libpulseaudio
   #  isocodes kerberos libxkbfile ];
 
-  nativeBuildInputs = [ pkgconfig autoreconfHook gettext /*gnome_common*/ intltool libxslt ];
+  preConfigurePhases = "confFixPhase";
+
+  confFixPhase = ''
+    patchShebangs ./autogen.sh
+    '';
+
+  autoreconfPhase = ''
+    NOCONFIGURE=1 bash ./autogen.sh
+    '';
+
+  nativeBuildInputs = [ pkgconfig autoreconfHook wrapGAppsHook gettext /*gnome_common*/ intltool libxslt libtool ];
 
   meta = {
     homepage = "http://cinnamon.linuxmint.com";
