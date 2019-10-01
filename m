From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] openmoji-color,openmoji-black: use upstream js builder
Date: Tue, 01 Oct 2019 13:45:58 +0000
Message-ID: <70177.patch.12d2e28182a3@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177/commits/12d2e28182a3ce6d29aad4f2fdb4134321da8e96
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/openmoji/default.nix | 32 ++++++++--------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/data/fonts/openmoji/default.nix b/pkgs/data/fonts/openmoji/default.nix
index b2afde61bd64..d511a78f7250 100644
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -2,6 +2,8 @@
 , stdenv
 , fetchFromGitHub
 , scfbuild
+, nodejs
+, nodePackages
 , python3Packages
 , variant ? "color" # "color" or "black"
 }:
@@ -25,36 +27,20 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     scfbuild
+    nodejs
+    nodePackages.glob
+    nodePackages.lodash
   ];
 
   buildPhase = ''
-    # Bash reimplementation of helpers/export-svg-font.js
-    # so we don't need to build all the node deps first
-    hexcodes=()
-    missingGlyphBlack='./black/svg/25A1.svg'
-    missingGlyphColor='./color/svg/25A1.svg'
-    for f in ./color/svg/*.svg; do
-      basename=$(basename "$f" .svg)
-      hexcodes+=(''${basename//-/ })
-      filename=$(basename "$f");
-      cp "./color/svg/$filename" "./font/tmp-color/$filename"
-      cp "./black/svg/$filename" "./font/tmp-black/$filename"
-    done
+    runHook preBuild
 
-    hexcodes=($(uniq<<<"''${hexcodes[@]}"))
+    node helpers/generate-font-glyphs.js
 
-    for h in ''${hexcodes[@]}; do
-      filename="$h.svg"
-      if [ ! -e "./color/svg/$filename" ]; then
-        echo "$h is missing -> substitute with \"Missing Glyph\": $filename"
-        cp $missingGlyphColor "./font/tmp-color/$filename"
-        cp $missingGlyphBlack "./font/tmp-black/$filename"
-      fi
-    done
-
-    # Actually build the font:
     cd font
     scfbuild -c scfbuild-${variant}.yml
+
+    runHook postBuild
   '';
 
   installPhase = ''
