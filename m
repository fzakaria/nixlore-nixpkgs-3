From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add libs needed for electron
Date: Thu, 30 Jan 2020 01:03:54 +0000
Message-ID: <78798.patch.052e19b32f90@nixpkgs.nixlore.dev>
In-Reply-To: <78798@nixpkgs.nixlore.dev>
References: <78798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78798/commits/052e19b32f90354ab2a8b74fc1dafdc6e8142c90
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/lsb.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/lsb.nix b/nixos/modules/config/lsb.nix
index e2fc1a862f95..12f6ffa88d38 100644
--- a/nixos/modules/config/lsb.nix
+++ b/nixos/modules/config/lsb.nix
@@ -41,7 +41,7 @@
       libxml2 libxslt
 
       # Bonus (not in LSB)
-      bzip2 curl expat libusb1 libcap dbus
+      bzip2 curl expat libusb1 libcap dbus libuuid
 
     ] ++ lib.optionals config.environment.lsb.enableDesktop [
       # Desktop
@@ -49,6 +49,8 @@
       ## Graphics Libraries (X11)
       xorg.libX11 xorg.libxcb xorg.libSM xorg.libICE xorg.libXt
       xorg.libXft xorg.libXrender xorg.libXext xorg.libXi xorg.libXtst
+      xorg.libXcursor xorg.libXcomposite xorg.libXfixes
+      xorg.libXdamage xorg.libXrandr xorg.libXScrnSaver xorg.libXfixes
       libxkbcommon
 
       ## OpenGL Libraries
@@ -58,7 +60,7 @@
       libpng12 libjpeg fontconfig freetype libtiff cairo pango atk
 
       ## GTK+ Stack Libraries
-      gtk2 gdk-pixbuf glib dbus-glib
+      gtk2 gdk-pixbuf glib dbus-glib at-spi2-core at-spi2-atk
 
       ## Qt Libraries
       qt4
