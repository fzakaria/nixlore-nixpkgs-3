From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: 2.0.12 -> 2.1.00
Date: Fri, 01 Jan 2027 22:21:57 +0000
Message-ID: <610322.patch.f556f4c14bed@nixpkgs.nixlore.dev>
In-Reply-To: <610322@nixpkgs.nixlore.dev>
References: <610322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610322/commits/f556f4c14bed9dc0d6a55657070a756d60d8632d
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flrig/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index 0e39a0ccb4a8..9d8ade13e248 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -2,23 +2,23 @@
   lib,
   stdenv,
   fetchurl,
-  fltk_1_3,
+  fltk_1_4,
   libjpeg,
   eudev,
   pkg-config,
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.12";
+  version = "2.1.00";
   pname = "flrig";
 
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/flrig-${version}.tar.gz";
-    hash = "sha256-wW3AB7aOe+Xas2M4EIXQvFyIQpBhFuzZ4W7nXJ1azL8=";
+    hash = "sha256-NCh1iNHL/wgVE6wdVKkRiYpr/eOlyjvYgfgGdwTxShI=";
   };
 
   buildInputs = [
-    fltk_1_3
+    fltk_1_4
     libjpeg
     eudev
   ];
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  env.FLTK_CONFIG = lib.getExe' (lib.getDev fltk_1_3) "fltk-config";
+  env.FLTK_CONFIG = lib.getExe' (lib.getDev fltk_1_4) "fltk-config";
 
   meta = {
     description = "Digital modem rig control program";
