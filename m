From: "ash lea" <ashlea@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nut: fix build with openssl 1.1
Date: Sun, 01 Sep 2019 21:47:33 +0000
Message-ID: <67906.patch.8d8a614e01d5@nixpkgs.nixlore.dev>
In-Reply-To: <67906@nixpkgs.nixlore.dev>
References: <67906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67906/commits/8d8a614e01d56d4133f70af63eedb88d994a485c
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nut/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
index 816918ca0638..2a570cd3317f 100644
--- a/pkgs/applications/misc/nut/default.nix
+++ b/pkgs/applications/misc/nut/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, neon, libusb, openssl, udev, avahi, freeipmi
-, libtool, makeWrapper }:
+{ stdenv, fetchurl, fetchpatch, autoreconfHook, pkgconfig, neon, libusb
+, openssl, udev, avahi, freeipmi, libtool, makeWrapper }:
 
 stdenv.mkDerivation rec {
   name = "nut-2.7.4";
@@ -9,9 +9,18 @@ stdenv.mkDerivation rec {
     sha256 = "19r5dm07sfz495ckcgbfy0pasx0zy3faa0q7bih69lsjij8q43lq";
   };
 
+  patches = [
+    # patching the autoconf scripts requires autoreconfHook to recreate ./configure
+    (fetchpatch {
+      name = "support-openssl-1.1.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/networkupstools/nut/pull/504.patch";
+      sha256 = "0jyns8iynkf5920831dl93n16rrkqqg5hb97w9gdq62910d8scdx";
+    })
+  ];
+
   buildInputs = [ neon libusb openssl udev avahi freeipmi libtool ];
 
-  nativeBuildInputs = [ pkgconfig makeWrapper ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig makeWrapper ];
 
   configureFlags =
     [ "--with-all"
