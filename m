From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] usbip: fix build on bcachefs kernel
Date: Wed, 22 Nov 2017 21:40:59 +0000
Message-ID: <31948.patch.0ebf8863da84@nixpkgs.nixlore.dev>
In-Reply-To: <31948@nixpkgs.nixlore.dev>
References: <31948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31948/commits/0ebf8863da84b43f9d9978faab746d7388751d63
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbip/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/usbip/default.nix b/pkgs/os-specific/linux/usbip/default.nix
index 83e200fbff4d..41254e2f3813 100644
--- a/pkgs/os-specific/linux/usbip/default.nix
+++ b/pkgs/os-specific/linux/usbip/default.nix
@@ -8,7 +8,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook libtool ];
   buildInputs = [ udev ];
 
-  sourceRoot = "${kernel.name}/tools/usb/usbip";
+  postUnpack = ''
+    cd tools/usb/usbip
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://github.com/torvalds/linux/tree/master/tools/usb/usbip;
