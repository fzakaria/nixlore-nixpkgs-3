From: "Martin Toman" <whomenope@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simplenote: 1.1.3 -> 1.5.0
Date: Sat, 13 Apr 2019 19:30:33 +0000
Message-ID: <59418.patch.4cc4d391621a@nixpkgs.nixlore.dev>
In-Reply-To: <59418@nixpkgs.nixlore.dev>
References: <59418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59418/commits/4cc4d391621a34338f27419071e979f3ab69fb9a
X-GitHub-Login: tinybeachthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/simplenote/default.nix | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
index 6a16741a06b5..e9593060ab8e 100644
--- a/pkgs/applications/misc/simplenote/default.nix
+++ b/pkgs/applications/misc/simplenote/default.nix
@@ -1,25 +1,26 @@
-{ fetchurl, stdenv, lib, zlib, glib, alsaLib, dbus, gtk2, atk, pango, freetype, fontconfig
-, libgnome-keyring3, gdk-pixbuf, cairo, cups, expat, libgpgerror, nspr
-, nss, xorg, libcap, systemd, libnotify ,libXScrnSaver, gnome2 }:
+{ fetchurl, stdenv, lib, zlib, glib, alsaLib, dbus, gtk3, atk, pango, freetype, fontconfig
+, libgnome-keyring3, gdk_pixbuf, cairo, cups, expat, libgpgerror, nspr
+, nss, xorg, libcap, systemd, at_spi2_atk, libnotify, libuuid, libXScrnSaver, gnome2 }:
+
+let version = "1.5.0"; in
 
 stdenv.mkDerivation rec {
 
-  name = "simplenote-${pkgver}";
-  pkgver = "1.1.3";
+  name = "simplenote-${version}";
 
   src = fetchurl {
-    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${pkgver}/Simplenote-linux-${pkgver}.tar.gz";
-    sha256 = "1z92yyjmg3bgfqfdpnysf98h9hhhnqzdqqigwlmdmn3d7fy49kcf";
+    url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x64.tar.gz";
+    sha256 = "9993cd9fd6c9a015aa85219abbaebe611d403bce4beb0dd94d0c7d3c2e1b9140";
   };
 
   buildCommand = let
 
     packages = [
-      stdenv.cc.cc zlib glib dbus gtk2 atk pango freetype libgnome-keyring3
-      fontconfig gdk-pixbuf cairo cups expat libgpgerror alsaLib nspr nss
+      stdenv.cc.cc zlib glib dbus gtk3 atk pango freetype libgnome-keyring3
+      fontconfig gdk_pixbuf cairo cups expat libgpgerror alsaLib nspr nss
       xorg.libXrender xorg.libX11 xorg.libXext xorg.libXdamage xorg.libXtst
       xorg.libXcomposite xorg.libXi xorg.libXfixes xorg.libXrandr
-      xorg.libXcursor libcap systemd libnotify libXScrnSaver gnome2.GConf
+      xorg.libXcursor libcap systemd at_spi2_atk libnotify libuuid libXScrnSaver gnome2.GConf
       xorg.libxcb
     ];
 
@@ -31,8 +32,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/
     mkdir -p $out/bin
     tar xvzf $src -C $out/share/
-    mv $out/share/Simplenote-linux-x64 $out/share/simplenote
-    mv $out/share/simplenote/Simplenote $out/share/simplenote/simplenote
+    mv $out/share/Simplenote-linux-${version}-x64 $out/share/simplenote
     mkdir -p $out/share/applications
 
     cat > $out/share/applications/simplenote.desktop << EOF
