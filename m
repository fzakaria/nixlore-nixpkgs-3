From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update: usb-mdeswitch 2.2.0 -> 2.2.1
Date: Thu, 12 Feb 2015 00:16:01 +0000
Message-ID: <6310.patch.c42bcab582a7@nixpkgs.nixlore.dev>
In-Reply-To: <6310@nixpkgs.nixlore.dev>
References: <6310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6310/commits/c42bcab582a7e4b46ab48031e77f1b82794b9a36
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/usb-modeswitch/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/usb-modeswitch/default.nix b/pkgs/development/tools/misc/usb-modeswitch/default.nix
index bba7ef7fad04..cc28b011829c 100644
--- a/pkgs/development/tools/misc/usb-modeswitch/default.nix
+++ b/pkgs/development/tools/misc/usb-modeswitch/default.nix
@@ -1,11 +1,15 @@
 { stdenv, fetchurl, pkgconfig, libusb1 }:
 
+let
+   version = "2.2.1";
+in
+
 stdenv.mkDerivation rec {
-  name = "usb-modeswitch-2.2.0";
+  name = "usb-modeswitch-${version}";
 
-  src =fetchurl {
+  src = fetchurl {
     url = "http://www.draisberghof.de/usb_modeswitch/${name}.tar.bz2";
-    sha256 = "0flaj3mq0xhzk72kkpclwglf77kcw5rkwvkaimn5zvbiw4yi0li7";
+    sha256 = "1jqih1g0y78w03rchpw7fjvzwjfakak61qjp7hbr1m5nnsh2dn9p";
   };
 
   # make clean: we always build from source. It should be necessary on x86_64 only
