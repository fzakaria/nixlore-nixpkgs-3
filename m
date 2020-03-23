From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerdfonts: expand capabilities
Date: Mon, 23 Mar 2020 01:58:38 +0000
Message-ID: <83174.patch.c2d0e30e8c67@nixpkgs.nixlore.dev>
In-Reply-To: <83174@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174/commits/c2d0e30e8c67ca09b41077d79ddf099d8cff6086
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow patching of fonts from derivation outputs
Fix output path of *.otf files
---
 pkgs/data/fonts/nerdfonts/default.nix | 32 ++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
index 8ffd0e3e43fd..2b437cdd16dc 100644
--- a/pkgs/data/fonts/nerdfonts/default.nix
+++ b/pkgs/data/fonts/nerdfonts/default.nix
@@ -1,26 +1,42 @@
-{ stdenv, fetchFromGitHub, which, withFont ? "" }:
+{ lib, stdenv, fetchFromGitHub
+, which, fonts ? []
+, patchFontDrvs ? [], patchFlags ? [ "mono" "windows" "complete" "careful" ], fontforge ? null }:
+
+assert patchFontDrvs != [] -> fontforge != null;
 
 stdenv.mkDerivation rec {
-  version = "2.1.0";
   pname = "nerdfonts";
+  version = "2.1.0";
+
   src = fetchFromGitHub {
     owner = "ryanoasis";
     repo = "nerd-fonts";
     rev = version;
     sha256 = "1la79y16k9rwcl2zsxk73c0kgdms2ma43kpjfqnq5jlbfdj0niwg";
   };
-  dontPatchShebangs = true;
-  buildInputs = [ which ];
+
+  nativeBuildInputs = [ which fontforge ];
+
   patchPhase = ''
     patchShebangs install.sh
     sed -i -e 's|font_dir="\$HOME/.local/share/fonts|font_dir="$out/share/fonts/truetype|g' install.sh
   '';
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    ./install.sh ${withFont}
+
+  ffPatcher = "fontforge -script font-patcher ${lib.concatMapStringsSep " " (flag: "--${flag}") patchFlags}";
+
+  installPhase = lib.concatMapStringsSep "\n" (drv: ''
+    find ${drv.out}/share/fonts -name '*.otf' \
+      -exec $ffPatcher --outputdir $out/share/fonts/opentype --extension otf "{}" \;
+    find ${drv.out}/share/fonts -name '*.ttf' \
+      -exec $ffPatcher --outputdir $out/share/fonts/truetype --extension ttf "{}" \;
+  '') patchFontDrvs + lib.optionalString (fonts != null) ''
+    ./install.sh ${lib.concatStringsSep " " fonts}
+
+    mkdir -p $out/share/fonts/opentype
+    find $out/share/fonts -name '*.otf' -exec mv "{}" $out/share/fonts/opentype \;
   '';
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = ''
       Nerd Fonts is a project that attempts to patch as many developer targeted
       and/or used fonts as possible. The patch is to specifically add a high
