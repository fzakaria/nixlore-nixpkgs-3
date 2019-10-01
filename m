From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] openmoji-black,openmoji-color: use scfbuild 2
Date: Tue, 01 Oct 2019 13:45:54 +0000
Message-ID: <70177.patch.0d454fd76c5a@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177/commits/0d454fd76c5a332afa2d65f21bbfc45046015617
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 25 ++-----------------------
 1 file changed, 2 insertions(+), 23 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index fc7af3d0e1fb..52072f45230e 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -10,19 +10,6 @@ let
     [ "color"              "black"              ]
     [ "OpenMoji-Color.ttf" "OpenMoji-Black.ttf" ]
     variant;
-  scfbuildOptions = stdenv.lib.optionalString (variant == "black") "--glyph-only";
-
-  # We have to use their scfbuild fork:
-  # https://github.com/hfg-gmuend/openmoji/tree/master/font#setup
-  scfbuildPatched = scfbuild.overrideAttrs (old: {
-    src = fetchFromGitHub {
-      owner = "b-g";
-      repo = "scfbuild";
-      rev = "880f690332fc9cc4dee0790921d331f13bd5acaa";
-      sha256 = "0d61gn69hgxn17jvs69xpblq9z1l85aymbrn6jjwqamhpcl42c04";
-    };
-    propagatedBuildInputs = old.propagatedBuildInputs ++ [ python3Packages.lxml ];
-  });
 
 in stdenv.mkDerivation rec {
   pname = "openmoji";
@@ -36,17 +23,9 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    scfbuildPatched
+    scfbuild
   ];
 
-  # Some id and data-* attributes in the svg files contain unicode characters,
-  # which scfbuild (a python2 program) does not like
-  # (https://github.com/13rac1/scfbuild/issues/14).
-  # Fortunately, it's only metadata which we can remove:
-  postPatch = ''
-    sed -Ei 's/(id|data-[^=]*)="[^"]*"//g' black/svg/*.svg color/svg/*.svg
-  '';
-
   buildPhase = ''
     # Bash reimplementation of helpers/export-svg-font.js
     # so we don't need to build all the node deps first
@@ -74,7 +53,7 @@ in stdenv.mkDerivation rec {
 
     # Actually build the font:
     cd font
-    scfbuild ${scfbuildOptions} -c scfbuild-${variant}.yml
+    scfbuild -c scfbuild-${variant}.yml
   '';
 
   installPhase = ''
