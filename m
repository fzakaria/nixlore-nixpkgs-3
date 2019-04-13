From: "Martin Toman" <whomenope@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: use hyphenated package names
Date: Sat, 13 Apr 2019 19:30:34 +0000
Message-ID: <59418.patch.f66dcd3a52f3@nixpkgs.nixlore.dev>
In-Reply-To: <59418@nixpkgs.nixlore.dev>
References: <59418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59418/commits/f66dcd3a52f3440e4de220bac89b1593f15c114d
X-GitHub-Login: tinybeachthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/simplenote/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
index e9593060ab8e..d821890209bd 100644
--- a/pkgs/applications/misc/simplenote/default.nix
+++ b/pkgs/applications/misc/simplenote/default.nix
@@ -1,6 +1,6 @@
 { fetchurl, stdenv, lib, zlib, glib, alsaLib, dbus, gtk3, atk, pango, freetype, fontconfig
-, libgnome-keyring3, gdk_pixbuf, cairo, cups, expat, libgpgerror, nspr
-, nss, xorg, libcap, systemd, at_spi2_atk, libnotify, libuuid, libXScrnSaver, gnome2 }:
+, libgnome-keyring3, gdk-pixbuf, cairo, cups, expat, libgpgerror, nspr
+, nss, xorg, libcap, systemd, at-spi2-atk, libnotify, libuuid, libXScrnSaver, gnome2 }:
 
 let version = "1.5.0"; in
 
@@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
 
     packages = [
       stdenv.cc.cc zlib glib dbus gtk3 atk pango freetype libgnome-keyring3
-      fontconfig gdk_pixbuf cairo cups expat libgpgerror alsaLib nspr nss
+      fontconfig gdk-pixbuf cairo cups expat libgpgerror alsaLib nspr nss
       xorg.libXrender xorg.libX11 xorg.libXext xorg.libXdamage xorg.libXtst
       xorg.libXcomposite xorg.libXi xorg.libXfixes xorg.libXrandr
-      xorg.libXcursor libcap systemd at_spi2_atk libnotify libuuid libXScrnSaver gnome2.GConf
-      xorg.libxcb
+      xorg.libXcursor libcap systemd at-spi2-atk libnotify libuuid libXScrnSaver
+      gnome2.GConf xorg.libxcb
     ];
 
     libPathNative = lib.makeLibraryPath packages;
