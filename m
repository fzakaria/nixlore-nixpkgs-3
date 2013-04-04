From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@cubata.homelinux.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dhewm3: add mesa to build inputs
Date: Thu, 04 Apr 2013 20:09:22 +0000
Message-ID: <449.patch.1717b494bf3b@nixpkgs.nixlore.dev>
In-Reply-To: <449@nixpkgs.nixlore.dev>
References: <449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449/commits/1717b494bf3bd69ae187e7758992e0ed99906c1f
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also removed an unused line I left over in previous commits.
---
 pkgs/games/dhewm3/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dhewm3/default.nix b/pkgs/games/dhewm3/default.nix
index 67e840d8862d..38b9f35e488c 100644
--- a/pkgs/games/dhewm3/default.nix
+++ b/pkgs/games/dhewm3/default.nix
@@ -1,5 +1,5 @@
-{stdenv, fetchurl, unzip, cmake, SDL, zlib, libjpeg, libogg, libvorbis
-, openalSoft , curl }:
+{stdenv, fetchurl, unzip, cmake, SDL, mesa, zlib, libjpeg, libogg, libvorbis
+, openalSoft, curl }:
 
 stdenv.mkDerivation rec {
   hash = "92a41322f4aa8bd45395d8088721c9a2bf43c79b";
@@ -7,7 +7,6 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "https://github.com/dhewm/dhewm3/zipball/${hash}";
     sha256 = "0c17k60xhimpqi1xi9s1l7jbc97pqjnk4lgwyjb0agc3dkr73zwd";
-    #name  = "dhewm-dhewm3-92a4132.zip";
   };
 
   unpackPhase = ''
@@ -15,7 +14,7 @@ stdenv.mkDerivation rec {
     cd */neo
   '';
 
-  buildInputs = [ unzip cmake SDL zlib libjpeg libogg libvorbis openalSoft
+  buildInputs = [ unzip cmake SDL mesa zlib libjpeg libogg libvorbis openalSoft
     curl ];
 
   meta = {
