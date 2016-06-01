From: "mingchuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstoedit: depend on libwebp to fix linker failure
Date: Wed, 01 Jun 2016 09:21:25 +0000
Message-ID: <15888.patch.443729eeed49@nixpkgs.nixlore.dev>
In-Reply-To: <15888@nixpkgs.nixlore.dev>
References: <15888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15888/commits/443729eeed49df6ca8cf34b46bf91d9bce92f19f
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the linker failure saying "cannot find -lwebp"
---
 pkgs/tools/graphics/pstoedit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/pstoedit/default.nix b/pkgs/tools/graphics/pstoedit/default.nix
index 624f5321c2a6..c8ecebc08689 100644
--- a/pkgs/tools/graphics/pstoedit/default.nix
+++ b/pkgs/tools/graphics/pstoedit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig, ghostscript, gd, libjpeg, zlib, plotutils }:
+{ stdenv, fetchurl, pkgconfig, ghostscript, gd, libjpeg, zlib, plotutils, libwebp }:
 
 stdenv.mkDerivation rec {
   name = "pstoedit-3.62";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0j410dm9nqwa7n03yiyz0jwvln0jlqc3n9iv4nls33yl6x3c8x40";
   };
 
-  buildInputs = [ pkgconfig ghostscript gd libjpeg zlib plotutils ];
+  buildInputs = [ pkgconfig ghostscript gd libjpeg zlib plotutils libwebp ];
 
   meta = { 
     description = "Translates PostScript and PDF graphics into other vector formats";
