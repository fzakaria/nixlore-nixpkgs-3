From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] alsa-tools: build almost all of them now
Date: Fri, 25 Sep 2015 10:28:57 +0000
Message-ID: <10053.patch.a24181e9a461@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/a24181e9a461be9ab0e8c69078fa714c9fe2103c
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index a1704173b528..a4e08f3e1ef5 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, alsaLib, gettext, ncurses, libsamplerate, gnumake, pkgconfig, gtk, fltk13, qt4}:
+{ stdenv, fetchurl, alsaLib, pkgconfig, gtk, gtk3, fltk13, qt }:
 
 stdenv.mkDerivation rec {
   name = "alsa-tools-${version}";
@@ -12,16 +12,20 @@ stdenv.mkDerivation rec {
     sha256 = "1lgvyb81md25s9ciswpdsbibmx9s030kvyylf0673w3kbamz1awl";
   };
 
+  enableParallelBuilding = true;
+
   phases = "unpackPhase patchPhase configurePhase buildPhase fixupPhase installPhase";
 
-  buildInputs = [ gettext alsaLib ncurses libsamplerate gnumake pkgconfig gtk fltk13 qt4 ];
+  buildInputs = [ alsaLib pkgconfig gtk gtk3 fltk13 qt ];
 
   patchPhase = ''
-    export tools="as10k1 hda-verb hdspmixer qlo10k1 seq usx2yloader echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
+    export tools="as10k1 hda-verb hdspmixer echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
+    # export tools="as10k1 hda-verb hdspmixer qlo10k1 seq usx2yloader echomixer hdajackretask hdspconf hwmixvolume mixartloader rmedigicontrol sscape_ctl vxloader envy24control hdajacksensetest hdsploader ld10k1 pcxhrloader sb16_csp us428control"
   '';
 
   configurePhase = ''
     for tool in $tools; do
+      echo "Tool: $tool:"
       cd "$tool"; ./configure --prefix="$out"; cd -
     done
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f1c5c2cb022..3d6fa4974fd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9427,7 +9427,7 @@ let
 
   alsaUtils = callPackage ../os-specific/linux/alsa-utils { };
   alsaOss = callPackage ../os-specific/linux/alsa-oss { };
-  alsaTools = callPackage ../os-specific/linux/alsa-tools { };
+  alsaTools = callPackage ../os-specific/linux/alsa-tools { qt = qt4; };
 
   microcodeAmd = callPackage ../os-specific/linux/microcode/amd.nix { };
 
