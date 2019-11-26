From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/73] fix: control-center build
Date: Tue, 26 Nov 2019 03:10:38 +0000
Message-ID: <74242.patch.5958b7ec300c@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/5958b7ec300c2a3c97c283798a3228d52845b81a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon/cinnamon-control-center/default.nix         | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
index 9c5c0c7ab919..38665efb13d7 100644
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchFromGitHub, pkgconfig, autoreconfHook, glib, gettext, cinnamon-desktop, intltool, libxslt, gtk3, libnotify,
 gnome-menus, libxml2, systemd, upower, cinnamon-settings-daemon, colord, polkit, ibus, libcanberra_gtk3, libpulseaudio, isocodes, kerberos,
-libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager }:
+libxkbfile, cinnamon-menus, dbus-glib, libgnomekbd, libxklavier, networkmanager, libwacom, gnome3 }:
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-control-center";
@@ -13,11 +13,12 @@ stdenv.mkDerivation rec {
     sha256 = "1rxm5n2prh182rxvjs7psxgjddikrjr8492j22060gmyvq55n7kc";
   };
 
- configureFlags = [ "--enable-systemd" "--disable-update-mimedb" ];
+  # TODO: fix network manager integration
+ configureFlags = [ "--enable-systemd" "--disable-update-mimedb" "--disable-networkmanager" "--disable-modemmanager" ];
 
  # patches = [ ./region.patch ];
 
- buildInputs = [ gtk3 glib cinnamon-desktop libnotify cinnamon-menus libxml2 dbus-glib systemd polkit libgnomekbd libxklavier networkmanager ];
+ buildInputs = [ gtk3 glib cinnamon-desktop libnotify cinnamon-menus libxml2 dbus-glib systemd polkit libgnomekbd libxklavier /* networkmanager */ colord cinnamon-settings-daemon libwacom gnome3.gnome-online-accounts ];
 
  #buildInputs = [
   #  glib gtk3 cinnamon-desktop
@@ -28,8 +29,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig autoreconfHook gettext /*gnome_common*/ intltool libxslt ];
 
-  preBuild = "patchShebangs ./scripts";
-
   meta = {
     homepage = "http://cinnamon.linuxmint.com";
     description = "Cinnamon control center" ;
