From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kicad: link through /lib and /share
Date: Tue, 26 May 2020 08:18:02 +0000
Message-ID: <88923.patch.ab08f195d95d@nixpkgs.nixlore.dev>
In-Reply-To: <88923@nixpkgs.nixlore.dev>
References: <88923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923/commits/ab08f195d95da9d47f1d0851aa98ee5dc07959ab
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pass through a kicad.py
and link to it with python.pkgs.kicad
to allow access to the bindings without pulling in the 3d models etc

linking /lib and /share should allow the same while keep kicad usable
it also exposes .desktop files and mime info
---
 .../science/electronics/kicad/default.nix          | 14 +++++++++++---
 pkgs/top-level/python-packages.nix                 |  6 +++---
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index a8340a2c22c4..921ba9e90860 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, gnome3, wxGTK30, wxGTK31
-, makeWrapper
+, makeWrapper, lndir
 , gsettings-desktop-schemas, hicolor-icon-theme
 , callPackage, callPackages
 , librsvg, cups
@@ -39,6 +39,8 @@ in
 stdenv.mkDerivation rec {
 
   passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;
+  # a link to this exists as python3.pkgs.[kicad|kicad-unstable]
+  passthru.py = python.pkgs.toPythonModule base;
   base = callPackage ./base.nix {
     inherit versions stable baseName;
     inherit wxGTK python wxPython;
@@ -52,12 +54,11 @@ stdenv.mkDerivation rec {
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
-  dontFixup = true;
 
   pythonPath = optionals (scriptingSupport)
     [ wxPython python.pkgs.six ];
 
-  nativeBuildInputs = [ makeWrapper ]
+  nativeBuildInputs = [ makeWrapper lndir ]
     ++ optionals (scriptingSupport)
       [ python.pkgs.wrapPython ];
 
@@ -109,6 +110,13 @@ stdenv.mkDerivation rec {
     )
   ;
 
+  # this should be in installPhase or postInstall...
+  fixupPhase = ''
+    mkdir -p $out/lib $out/share
+    lndir ${base}/lib $out/lib
+    lndir ${base}/share $out/share
+  '';
+
   # can't run this for each pname
   # stable and unstable are in the same versions.nix
   # and kicad-small reuses stable
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d644092758a0..dd4526286345 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3181,9 +3181,9 @@ in {
 
   jsonwatch = callPackage ../development/python-modules/jsonwatch { };
 
-  kicad = disabledIf isPy27 (toPythonModule (pkgs.kicad.override {
-    python3 = python;
-  }).src);
+  # kicad's built with python3 only
+  kicad = disabledIf isPy27 pkgs.kicad.py;
+  kicad-unstable = disabledIf isPy27 pkgs.kicad-unstable.py;
 
   latexcodec = callPackage ../development/python-modules/latexcodec {};
 
