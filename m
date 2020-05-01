From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerdfonts: reuse individual fonts
Date: Fri, 01 May 2020 11:13:27 +0000
Message-ID: <86459.patch.5c158af459f8@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459/commits/5c158af459f87f221df5da942132e4a0bf2e6131
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous implementation installed all selected fonts under the same store path
and created a new store path for each different selection of fonts. Therefore,
when making changes to `fonts` argument, a new path containing all the selected
fonts was created. This causes unnecessary re-building of fonts and disk space
usage. This change puts each font under separate store paths and just combines
them with `symlinkJoin`. Now, making changes to `fonts` argument causes only
rebuilding of a very light wrapping package.
---
 pkgs/data/fonts/nerdfonts/default.nix | 56 +++++++++++++++------------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
index 35f43c14df48..d3d8a4dfec1c 100644
--- a/pkgs/data/fonts/nerdfonts/default.nix
+++ b/pkgs/data/fonts/nerdfonts/default.nix
@@ -2,6 +2,7 @@
 , fetchurl
 , lib
 , unzip
+, symlinkJoin
 # To select only certain fonts, put a list of strings to `fonts`: every key in
 # ./shas.nix is an optional font
 , fonts ? []
@@ -25,33 +26,40 @@ let
     fName:
     fontsShas."${fName}"
   );
-  srcs = lib.attrsets.mapAttrsToList (
+  # Create a separate derivation for each individual font so that a font doesn't
+  # need to be rebuilt when used in different selection fonts. Reduces
+  # unnecessary rebuilds and disk usage.
+  fontPkgs = lib.attrsets.mapAttrsToList (
     fName:
     fSha:
-    (fetchurl {
-      url = "https://github.com/ryanoasis/nerd-fonts/releases/download/v${version}/${fName}.zip";
-      sha256 = fSha;
-    })
+    stdenv.mkDerivation rec {
+      inherit version;
+      pname = "nerdfonts-${fName}";
+      src = fetchurl {
+        url = "https://github.com/ryanoasis/nerd-fonts/releases/download/v${version}/${fName}.zip";
+        sha256 = fSha;
+      };
+      nativeBuildInputs = [
+        unzip
+      ];
+      sourceRoot = ".";
+      installPhase = ''
+        find -name \*.otf -exec mkdir -p $out/share/fonts/opentype/NerdFonts \; -exec mv {} $out/share/fonts/opentype/NerdFonts \;
+        find -name \*.ttf -exec mkdir -p $out/share/fonts/truetype/NerdFonts \; -exec mv {} $out/share/fonts/truetype/NerdFonts \;
+      '';
+      meta = with stdenv.lib; {
+        description = "${fName} font in Nerdfonts collection";
+        homepage = "https://nerdfonts.com/";
+        maintainers = with maintainers; [ doronbehar ];
+        hydraPlatforms = []; # 'Output limit exceeded' on Hydra
+      };
+    }
   ) selectedFontsShas;
-in
-
-stdenv.mkDerivation rec {
-  inherit version;
-  inherit srcs;
-  pname = "nerdfonts";
-  nativeBuildInputs = [
-    unzip
-  ];
-  sourceRoot = ".";
-  buildPhase = ''
-    echo "selected fonts are ${toString selectedFonts}"
-    ls *.otf *.ttf
-  '';
-  installPhase = ''
-    find -name \*.otf -exec mkdir -p $out/share/fonts/opentype/NerdFonts \; -exec mv {} $out/share/fonts/opentype/NerdFonts \;
-    find -name \*.ttf -exec mkdir -p $out/share/fonts/truetype/NerdFonts \; -exec mv {} $out/share/fonts/truetype/NerdFonts \;
-  '';
-
+in symlinkJoin {
+  # This package is just a thin symlink join which wraps the separate font
+  # packages under the same store path.
+  name = "nerdfonts-${version}";
+  paths = fontPkgs;
   meta = with stdenv.lib; {
     description = "Iconic font aggregator, collection, & patcher. 3,600+ icons, 50+ patched fonts";
     longDescription = ''
