From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] always use qt4
Date: Fri, 25 Sep 2015 10:28:59 +0000
Message-ID: <10053.patch.15a7ecf1f9a1@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/15a7ecf1f9a1ab6bea6ab09cb3a52df307910cb5
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index 36fc0ace8708..5eb3d90a600e 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, alsaLib, pkgconfig, gtk, gtk3, fltk13, qt }:
+{ stdenv, fetchurl, alsaLib, pkgconfig, gtk, gtk3, fltk13, qt4 }:
 
 stdenv.mkDerivation rec {
   name = "alsa-tools-${version}";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   phases = "unpackPhase patchPhase configurePhase buildPhase fixupPhase installPhase";
 
-  buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 qt ];
+  buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 qt4 ];
 
   patchPhase = ''
     export tools="as10k1 hda-verb hdspmixer echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d6fa4974fd1..3f1c5c2cb022 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9427,7 +9427,7 @@ let
 
   alsaUtils = callPackage ../os-specific/linux/alsa-utils { };
   alsaOss = callPackage ../os-specific/linux/alsa-oss { };
-  alsaTools = callPackage ../os-specific/linux/alsa-tools { qt = qt4; };
+  alsaTools = callPackage ../os-specific/linux/alsa-tools { };
 
   microcodeAmd = callPackage ../os-specific/linux/microcode/amd.nix { };
 
