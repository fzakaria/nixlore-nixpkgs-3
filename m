From: "C0DEHERO" <codehero@nerdpol.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supertuxkart: update 0.8.1 -> 0.9
Date: Sun, 17 May 2015 02:05:28 +0000
Message-ID: <7862.patch.e505663051c3@nixpkgs.nixlore.dev>
In-Reply-To: <7862@nixpkgs.nixlore.dev>
References: <7862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7862/commits/e505663051c37e15b1d979465b2a5250cee219e5
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   |  1 +
 pkgs/games/super-tux-kart/default.nix | 38 +++++++++++++++------------
 2 files changed, 22 insertions(+), 17 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 6906abd2c78c..f13e05708c4a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -43,6 +43,7 @@
   bosu = "Boris Sukholitko <boriss@gmail.com>";
   bramd = "Bram Duvigneau <bram@bramd.nl>";
   bstrik = "Berno Strik <dutchman55@gmx.com>";
+  c0dehero = "CodeHero <codehero@nerdpol.ch>";
   calrama = "Moritz Maxeiner <moritz@ucworks.org>";
   campadrenalin = "Philip Horger <campadrenalin@gmail.com>";
   cdepillabout = "Dennis Gosnell <cdep.illabout@gmail.com>";
diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
index f3574d137d39..29e923108e18 100644
--- a/pkgs/games/super-tux-kart/default.nix
+++ b/pkgs/games/super-tux-kart/default.nix
@@ -1,30 +1,34 @@
-{ fetchurl, cmake, stdenv, plib, SDL, openal, freealut, mesa
+{ fetchgit, fetchsvn, cmake, stdenv, plib, SDL, openal, freealut, mesa
 , libvorbis, libogg, gettext, libXxf86vm, curl, pkgconfig
-, fribidi, autoconf, automake, libtool, bluez }:
+, fribidi, autoconf, automake, libtool, bluez, libjpeg }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.1";
   name = "supertuxkart-${version}";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/supertuxkart/${name}-src.tar.bz2";
-    sha256 = "1mpqmi62a2kl6n58mw11fj0dr5xiwmjkqnfmd2z7ghdhc6p02lrk";
-  };
-
+  version = "0.9";
+  srcs = [
+    (fetchgit {
+      url = "https://github.com/supertuxkart/stk-code";
+      rev = "28a525f6d4aba2667c41a549b027149fcceda97e";
+      sha256 = "0b5izr7j3clm6pcxanwwaas06f17wi454s6hwmgv1mg48aay2v97";
+      name = "stk-code";
+    })
+    (fetchsvn {
+      url = "https://svn.code.sf.net/p/supertuxkart/code/stk-assets";
+      rev = "16293";
+      sha256 = "07jdkli28xr3rcxvixyy5bwi26n5i7dkhd9q0j4wifgs4pymm8r5";
+      name = "stk-assets";
+    })
+  ];
+  
   buildInputs = [
     plib SDL openal freealut mesa libvorbis libogg gettext
-    libXxf86vm curl pkgconfig fribidi autoconf automake libtool cmake bluez
+    libXxf86vm curl pkgconfig fribidi autoconf automake libtool cmake bluez libjpeg
   ];
 
   enableParallelBuilding = true;
 
-  preConfigure = ''
-    echo Building internal Irrlicht
-    cd lib/irrlicht/source/Irrlicht/
-    cp "${mesa}"/include/GL/{gl,glx,wgl}ext.h .
-    NDEBUG=1 make ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES} -l''${NIX_BUILD_CORES}}
-    cd -
-  '';
+  sourceRoot = "stk-code";
 
   meta = {
     description = "A Free 3D kart racing game";
@@ -35,6 +39,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = http://supertuxkart.sourceforge.net/;
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = with stdenv.lib.maintainers; [ fuuzetsu ];
+    maintainers = with stdenv.lib.maintainers; [ c0dehero fuuzetsu ];
   };
 }
