From: "cap" <cap@libre.community>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aircrack-ng: fixed missing dependency for airmon-ng
Date: Sun, 15 Dec 2019 17:49:34 +0000
Message-ID: <75699.patch.6d44cb6e9d2d@nixpkgs.nixlore.dev>
In-Reply-To: <75699@nixpkgs.nixlore.dev>
References: <75699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75699/commits/6d44cb6e9d2dcb029a3fa7e097dc45b8bde9e2af
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2978ca21804e5c400e59d7c47bb25f79433601c7)
---
 pkgs/tools/networking/aircrack-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
index f367d2817cd1..9d948eaf8221 100644
--- a/pkgs/tools/networking/aircrack-ng/default.nix
+++ b/pkgs/tools/networking/aircrack-ng/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, libpcap, openssl, zlib, wirelesstools
 , iw, ethtool, pciutils, libnl, pkgconfig, makeWrapper
-, autoreconfHook }:
+, autoreconfHook, usbutils }:
 
 stdenv.mkDerivation rec {
   name = "aircrack-ng-1.5.2";
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     wrapProgram $out/bin/airmon-ng --prefix PATH : ${stdenv.lib.makeBinPath [
-      ethtool iw pciutils
+      ethtool iw pciutils usbutils
     ]}
   '';
 
