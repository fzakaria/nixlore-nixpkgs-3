From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patching to support nixos newer libpng
Date: Mon, 07 Jan 2019 17:38:41 +0000
Message-ID: <53581.patch.31dd4662eadf@nixpkgs.nixlore.dev>
In-Reply-To: <53581@nixpkgs.nixlore.dev>
References: <53581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53581/commits/31dd4662eadf68ca6aca41547eb460827b7d9f9f
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libsvg/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsvg/default.nix b/pkgs/development/libraries/libsvg/default.nix
index 47e64e8d3d4f..04e7b8ae9241 100644
--- a/pkgs/development/libraries/libsvg/default.nix
+++ b/pkgs/development/libraries/libsvg/default.nix
@@ -4,13 +4,20 @@ stdenv.mkDerivation rec {
   name = "libsvg-${version}";
   version = "0.1.4";
 
-  buildInputs = [ pkgconfig libpng libjpeg libxml2 ]; 
+  buildInputs = [ pkgconfig libxml2 libpng libjpeg ];
 
   src = fetchurl {
       url = "http://cairographics.org/snapshots/libsvg-0.1.4.tar.gz";
       sha256 = "13xw0ka1wpzlpdzvds555rzwsf0g9pk1ns9q4fqp4sk75qlzjfsc";
   };
- 
+
+  # The function png_set_gray_1_2_4_to_8() was removed. It has been
+  # deprecated since libpng-1.0.18 and 1.2.9, when it was replaced
+  # with png_set_expand_gray_1_2_4_to_8()
+  patchPhase = ''
+    substituteInPlace src/svg_image.c --replace "png_set_gray_1_2_4_to_8" "png_set_expand_gray_1_2_4_to_8"
+  '';
+
   meta = with stdenv.lib; {    
     description = "A library for parsing SVG files";
     homepage = http://cairographics.org/;
