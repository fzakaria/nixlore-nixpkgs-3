From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: 3.4.46 -> 3.4.47
Date: Sun, 24 Apr 2016 17:08:17 +0000
Message-ID: <14954.patch.e74289decc99@nixpkgs.nixlore.dev>
In-Reply-To: <14954@nixpkgs.nixlore.dev>
References: <14954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14954/commits/e74289decc997a21339471ce25e4eeb436329bd9
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/maim/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/graphics/maim/default.nix b/pkgs/tools/graphics/maim/default.nix
index fe812eac7d4b..fb674bc8d808 100644
--- a/pkgs/tools/graphics/maim/default.nix
+++ b/pkgs/tools/graphics/maim/default.nix
@@ -1,17 +1,15 @@
-{ stdenv, fetchurl, cmake, gengetopt, imlib2, libXrandr, libXfixes
-, cppcheck}:
+{ stdenv, fetchurl, cmake, gengetopt, imlib2, libXrandr, libXfixes }:
 
 stdenv.mkDerivation rec {
   name = "maim-${version}";
-  version = "3.4.46";
+  version = "3.4.47";
 
   src = fetchurl {
     url = "https://github.com/naelstrof/maim/archive/v${version}.tar.gz";
-    sha256 = "04gb858g0rrvdiva2dxwsfd7dmq62r67irnc8cpd0r02hr92dr6n";
+    sha256 = "0kfp7k55bxc5h6h0wv8bwmsc5ny66h9ra2z4dzs4yzszq16544pv";
   };
 
-  buildInputs = [ cmake gengetopt imlib2 libXrandr libXfixes ]
-                ++ stdenv.lib.optional doCheck cppcheck;
+  buildInputs = [ cmake gengetopt imlib2 libXrandr libXfixes ];
 
   doCheck = false;
 
