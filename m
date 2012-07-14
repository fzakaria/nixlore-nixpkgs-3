From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] * Updated usbutils to 005. (Upstream decided to restart numbering versions from 001. Urgh.)
Date: Sat, 14 Jul 2012 18:43:24 +0000
Message-ID: <48.patch.76c0be09f8aa@nixpkgs.nixlore.dev>
In-Reply-To: <48@nixpkgs.nixlore.dev>
References: <48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48/commits/76c0be09f8aa397231f81c998c9b4d850e4a50df
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

svn path=/nixpkgs/branches/x-updates/; revision=34180
---
 pkgs/os-specific/linux/usbutils/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/usbutils/default.nix b/pkgs/os-specific/linux/usbutils/default.nix
index 8dc7325a623c..ed8cc56d2676 100644
--- a/pkgs/os-specific/linux/usbutils/default.nix
+++ b/pkgs/os-specific/linux/usbutils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, libusb }:
+{ stdenv, fetchurl, pkgconfig, libusb1, zlib, autoconf, automake, libtool }:
 
 let
 
@@ -11,14 +11,16 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "usbutils-0.86";
+  name = "usbutils-005";
   
   src = fetchurl {
-    url = "mirror://kernel/linux/utils/usb/usbutils/${name}.tar.gz";
-    sha256 = "1x0jkiwrgdb8qwy21iwhxpc8k61apxqp1901h866d1ydsakbxcmk";
+    url = mirror://debian/pool/main/u/usbutils/usbutils_005.orig.tar.gz;
+    sha256 = "05sxkm7b7lj8p8kr8kw68m49h66351s803z42233b8lssmc3wlra";
   };
   
-  buildInputs = [ pkgconfig libusb ];
+  buildInputs = [ pkgconfig libusb1 autoconf automake libtool zlib ];
+
+  preConfigure = "autoreconf -i";
   
   preBuild = "bunzip2 < ${usbids} > usb.ids";
 
