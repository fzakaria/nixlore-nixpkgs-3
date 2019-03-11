From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kicad: make module list overridable
Date: Mon, 11 Mar 2019 21:22:05 +0000
Message-ID: <57452.patch.d0fc807347a4@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452/commits/d0fc807347a4f1f2dc44bb59564268c64423caac
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves module definition into passthru. Otherwise building kicad
would still require all modules to be built first even if they are not
used.

Also this drops preferLocalBuild from packages3d. hydraPlatforms should
do what we need to. preferLocalBuild would addtitionaly disable remote
builders, which is probably not what we want.
---
 .../science/electronics/kicad/default.nix     | 58 ++++++++++---------
 1 file changed, 32 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 08daabf6f016..de47589aef80 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -5,14 +5,14 @@
 , oceSupport ? true, opencascade
 , ngspiceSupport ? true, libngspice
 , swig, python, pythonPackages
-, lndir, withLibraries ? true, with3DPackages ? false
+, lndir, with3DPackages ? false
 }:
 
 assert ngspiceSupport -> libngspice != null;
 
 with lib;
 let
-  mkLib = version: name: sha256: stdenv.mkDerivation {
+  mkLib = version: name: sha256: attrs: stdenv.mkDerivation ({
     name = "kicad-${name}-${version}";
     src = fetchFromGitHub {
       owner = "KiCad";
@@ -23,7 +23,7 @@ let
     nativeBuildInputs = [
       cmake
     ];
-  };
+  } // attrs);
 
 in stdenv.mkDerivation rec {
   name = "kicad-${version}";
@@ -71,31 +71,37 @@ in stdenv.mkDerivation rec {
   # this breaks other applications in kicad
   dontWrapGApps = true;
 
-  i18n = (mkLib version "i18n" "1hkc240gymhmyv6r858mq5d2slz0vjqc47ah8wn82vvmb83fpnjy").overrideAttrs (_: {
-    buildInputs = [
-      gettext
-    ];
-  });
-
-  symbols = mkLib version "symbols" "1rjh2pjcrc3bhcgyyskj5pssm7vffrjk0ymwr70fb7sjpmk96yjk";
-
-  footprints = mkLib version "footprints" "19khqyrbrqsdzxvm1b1vxfscxhss705fqky0ilrbvnbvf27fnx8w";
-
-  templates = mkLib version "templates" "0rlzq1n09n0sf2kj5c9bvbnkvs6cpycjxmxwcswql0fbpcp0sql7";
+  passthru = {
+    i18n = mkLib version "i18n" "1hkc240gymhmyv6r858mq5d2slz0vjqc47ah8wn82vvmb83fpnjy" {
+      buildInputs = [
+        gettext
+      ];
+      meta.license = licenses.gpl2; # https://github.com/KiCad/kicad-i18n/issues/3
+    };
+    symbols = mkLib version "symbols" "1rjh2pjcrc3bhcgyyskj5pssm7vffrjk0ymwr70fb7sjpmk96yjk" {
+      meta.license = licenses.cc-by-sa-40;
+    };
+    footprints = mkLib version "footprints" "19khqyrbrqsdzxvm1b1vxfscxhss705fqky0ilrbvnbvf27fnx8w" {
+      meta.license = licenses.cc-by-sa-40;
+    };
+    templates = mkLib version "templates" "0rlzq1n09n0sf2kj5c9bvbnkvs6cpycjxmxwcswql0fbpcp0sql7" {
+      meta.license = licenses.cc-by-sa-40;
+    };
+    packages3d = mkLib version "packages3d" "135jyrljgknnv2y35skhnwcxg16yxxkfbcx07nad3vr4r76zk3am" {
+      hydraPlatforms = []; # this is a ~1 GiB download, occupies ~5 GiB in store
+      meta.license = licenses.cc-by-sa-40;
+    };
+  };
 
-  packages3d = (mkLib version "packages3d" "135jyrljgknnv2y35skhnwcxg16yxxkfbcx07nad3vr4r76zk3am").overrideAttrs (_: {
-    hydraPlatforms = []; # Disable big package3d library
-    preferLocalBuild = true;
-  });
+  modules = with passthru;
+    [ i18n symbols footprints templates ]
+    ++ optional with3DPackages packages3d;
 
   postInstall = ''
-    lndir -silent $i18n/share $out/share
-  '' + optionalString withLibraries ''
-    lndir -silent $symbols/share $out/share
-    lndir -silent $footprints/share $out/share
-    lndir -silent $templates/share $out/share
-  '' + optionalString with3DPackages ''
-    lndir -silent $packages3d/share $out/share
+    mkdir -p $out/share
+    for module in $modules; do
+      lndir $module/share $out/share
+    done
   '';
 
   preFixup = ''
@@ -108,7 +114,7 @@ in stdenv.mkDerivation rec {
   meta = {
     description = "Free Software EDA Suite";
     homepage = http://www.kicad-pcb.org/;
-    license = [ licenses.gpl2 ] ++ optional (withLibraries || with3DPackages) licenses.cc-by-sa-40;
+    license = licenses.gpl2;
     maintainers = with maintainers; [ berce ];
     platforms = with platforms; linux;
   };
