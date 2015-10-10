From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] Add non (hopefully the right way)
Date: Sat, 10 Oct 2015 16:02:00 +0000
Message-ID: <10305.patch.533d08b06de7@nixpkgs.nixlore.dev>
In-Reply-To: <10305@nixpkgs.nixlore.dev>
References: <10305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10305/commits/533d08b06de7f75f67e5d4dd0ab16cfcdf17070a
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 5 +++--
 pkgs/top-level/all-packages.nix         | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
index a2fb69c278b3..e283d12571f9 100644
--- a/pkgs/applications/audio/non/default.nix
+++ b/pkgs/applications/audio/non/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pkgs, fetchgit}:
+{ stdenv, fetchgit, pkgconfig, python2, cairo, libjpeg, ntk, libjack2, libsndfile, ladspaH, liblrdf, liblo, libsigcxx}:
 
 stdenv.mkDerivation rec {
   name = "non";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "1v5lks2m27837p84x9ffrl6rgdgx1my29n2cq27ifd13w9y8694s";
   };
 
-    buildInputs = [ pkgs.pkgconfig pkgs.python2 pkgs.cairo pkgs.libjpeg pkgs.ntk pkgs.libjack2 pkgs.libsndfile pkgs.ladspaH pkgs.liblrdf pkgs.liblo pkgs.libsigcxx ];
+    buildInputs = [ pkgconfig python2 cairo libjpeg ntk libjack2 libsndfile ladspaH liblrdf liblo libsigcxx ];
     configurePhase = ''python waf configure --prefix=$out'';
     buildPhase = ''python waf build'';
     installPhase = ''python waf install'';
@@ -21,5 +21,6 @@ Workstation";
     homepage = "http://non.tuxfamily.org/";
     license = stdenv.lib.licenses.lgpl21;
     platforms = stdenv.lib.platforms.linux;
+    maintainers = stdenv.lib.maintainers.nico202;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca93d7d46553..505e8e113c1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7695,6 +7695,7 @@ let
   };
 
   non = callPackage ../applications/audio/non { };
+  
   nspr = callPackage ../development/libraries/nspr { };
 
   nss = lowPrio (callPackage ../development/libraries/nss { });
@@ -12378,7 +12379,7 @@ let
 
   pencil = callPackage ../applications/graphics/pencil { };
 
-  perseus = callPackage ../applications/science/math/perseus {};  
+  perseus = callPackage ../applications/science/math/perseus {};
 
   petrifoo = callPackage ../applications/audio/petrifoo {
     inherit (gnome) libgnomecanvas;
@@ -15187,4 +15188,3 @@ tweakAlias = _n: alias: with lib;
   else alias;
 
 in lib.mapAttrs tweakAlias aliases // self; in pkgs
-
