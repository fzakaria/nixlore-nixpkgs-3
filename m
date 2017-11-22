From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] usbip: revert autoreconfHook
Date: Wed, 22 Nov 2017 21:41:00 +0000
Message-ID: <31948.patch.0ba8be45f033@nixpkgs.nixlore.dev>
In-Reply-To: <31948@nixpkgs.nixlore.dev>
References: <31948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31948/commits/0ba8be45f033abcaab7f496a225ad16a592cdd97
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for breakage, I was testing the wrong code
---
 pkgs/os-specific/linux/usbip/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/usbip/default.nix b/pkgs/os-specific/linux/usbip/default.nix
index 41254e2f3813..497b5c191669 100644
--- a/pkgs/os-specific/linux/usbip/default.nix
+++ b/pkgs/os-specific/linux/usbip/default.nix
@@ -1,15 +1,16 @@
-{ stdenv, kernel, udev, autoreconfHook, libtool }:
+{ stdenv, kernel, udev, autoconf, automake, libtool }:
 
 stdenv.mkDerivation rec {
   name = "usbip-${kernel.name}";
 
   src = kernel.src;
 
-  nativeBuildInputs = [ autoreconfHook libtool ];
+  nativeBuildInputs = [ autoconf automake libtool ];
   buildInputs = [ udev ];
 
-  postUnpack = ''
+  preConfigure = ''
     cd tools/usb/usbip
+    ./autogen.sh
   '';
 
   meta = with stdenv.lib; {
