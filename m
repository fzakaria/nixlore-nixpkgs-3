From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] usbip: simplify build
Date: Wed, 22 Nov 2017 21:40:58 +0000
Message-ID: <31948.patch.a21f0e3caefb@nixpkgs.nixlore.dev>
In-Reply-To: <31948@nixpkgs.nixlore.dev>
References: <31948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31948/commits/a21f0e3caefbfa4c82bbb250f90e0056677f3c22
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbip/default.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/usbip/default.nix b/pkgs/os-specific/linux/usbip/default.nix
index 3878a64b90e8..83e200fbff4d 100644
--- a/pkgs/os-specific/linux/usbip/default.nix
+++ b/pkgs/os-specific/linux/usbip/default.nix
@@ -1,21 +1,19 @@
-{ stdenv, lib, kernel, udev, autoconf, automake, libtool }:
+{ stdenv, kernel, udev, autoreconfHook, libtool }:
 
 stdenv.mkDerivation rec {
   name = "usbip-${kernel.name}";
 
   src = kernel.src;
 
-  buildInputs = [ udev autoconf automake libtool ];
+  nativeBuildInputs = [ autoreconfHook libtool ];
+  buildInputs = [ udev ];
 
-  preConfigure = ''
-    cd tools/usb/usbip/
-    ./autogen.sh
-  '';
+  sourceRoot = "${kernel.name}/tools/usb/usbip";
 
-  meta = {
+  meta = with stdenv.lib; {
     homepage = https://github.com/torvalds/linux/tree/master/tools/usb/usbip;
     description = "allows to pass USB device from server to client over the network";
-    license = lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
+    license = licenses.gpl2;
+    platforms = platforms.linux;
   };
 }
