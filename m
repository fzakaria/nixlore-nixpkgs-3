From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fira-code-symbols: 20160811 -> 20191205
Date: Thu, 05 Dec 2019 07:35:25 +0000
Message-ID: <75034.patch.bffeb3c859a6@nixpkgs.nixlore.dev>
In-Reply-To: <75034@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034/commits/bffeb3c859a69ea2ac4598463c937765af766198
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate font from current fira-code font instead of downloading the old one.
---
 pkgs/data/fonts/fira-code/fira_code_patch.py | 58 ++++++++++++++++++++
 pkgs/data/fonts/fira-code/symbols.nix        | 30 ++++++----
 2 files changed, 78 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/data/fonts/fira-code/fira_code_patch.py

diff --git a/pkgs/data/fonts/fira-code/fira_code_patch.py b/pkgs/data/fonts/fira-code/fira_code_patch.py
new file mode 100644
index 000000000000..ee4531b6bcea
--- /dev/null
+++ b/pkgs/data/fonts/fira-code/fira_code_patch.py
@@ -0,0 +1,58 @@
+#!/bin/env python3
+
+import os
+import sys
+import argparse
+from glob import glob
+from itertools import chain
+
+import fontforge
+
+ADDITIONAL_LIGATURES = [
+    'x.multiply',
+    'colon.uc',
+    'plus.lc',
+    'plus.tosf2',
+]
+
+
+def run(fontpath, outpath, starting_point=0xe100):
+    try:
+        font = fontforge.open(fontpath)
+        font.fontname   = font.fontname.replace('FiraCode', 'FiraCodeSymbols')
+        font.fullname   = font.fullname.replace('Fira Code', 'Fira Code Symbols' )
+        font.familyname = font.familyname.replace('Fira Code', 'Fira Code Symbols' )
+        ligatures = list(filter(lambda x: x.glyphname.endswith('.liga'),
+                                font.glyphs()))
+
+        for i, glyph in enumerate(ligatures):
+            point = starting_point + i
+            # You could also create a reference instead of defining an
+            # encoding, but I don't recommend that, as it causes some
+            # problems with character width
+            # name = glyph.glyphname
+            # newchar = font.createChar(point, name + '.private')
+            # newchar.addReference(name)
+            glyph.unicode = point
+        font.generate(outpath)
+    finally:
+        font.close()
+
+def main(argv):
+    parser = argparse.ArgumentParser()
+    parser.add_argument('--output-dir', '-o', type=str)
+    parser.add_argument('fonts', nargs='+',
+                        help='font files to process')
+    argvals = parser.parse_args(argv)
+
+    output = argvals.output_dir
+    fonts = argvals.fonts
+
+    os.makedirs(output, exist_ok=True)
+
+    for f in chain.from_iterable(map(glob, fonts)):
+        run(f, os.path.join(output, os.path.basename(f)))
+
+
+if __name__ == '__main__':
+    main(sys.argv[1:])
diff --git a/pkgs/data/fonts/fira-code/symbols.nix b/pkgs/data/fonts/fira-code/symbols.nix
index 624616bdd580..346923307c10 100644
--- a/pkgs/data/fonts/fira-code/symbols.nix
+++ b/pkgs/data/fonts/fira-code/symbols.nix
@@ -1,16 +1,23 @@
-{ stdenv, fetchzip }:
+{ stdenv, fira-code, python3, fontforge }:
 
-fetchzip {
-  name = "fira-code-symbols-20160811";
+let pythonEnv = python3.withPackages (p: [ p.fontforge ]);
+in stdenv.mkDerivation {
+  name = "fira-code-symbols-20191205";
+  # https://gist.github.com/xieve/d5a01cc59896c3973cb16df9ba8d30d4
+  src = ./fira_code_patch.py;
 
-  url = "https://github.com/tonsky/FiraCode/files/412440/FiraCode-Regular-Symbol.zip";
+  nativeBuildInputs = [ fontforge pythonEnv fira-code ];
 
-  postFetch = ''
-    mkdir -p $out/share/fonts
-    unzip -j $downloadedFile -d $out/share/fonts/opentype
-  '';
+  phases = [ "buildPhase" "installPhase" ];
 
-  sha256 = "19krsp22rin74ix0i19v4bh1c965g18xkmz1n55h6n6qimisnbkm";
+  buildPhase = ''
+    python3 $src -o . ${fira-code}/share/fonts/opentype/*.otf
+    '';
+
+  installPhase = ''
+    mkdir -p ${placeholder "out"}/share/fonts/opentype
+    ls *.otf | sed s/FiraCode-// | xargs -I{} -n1 cp FiraCode-{} ${placeholder "out"}/share/fonts/opentype/FiraCodeSymbols-{}
+  '';
 
   meta = with stdenv.lib; {
     description = "FiraCode unicode ligature glyphs in private use area";
@@ -18,9 +25,12 @@ fetchzip {
       FiraCode uses ligatures, which some editors don’t support.
       This addition adds them as glyphs to the private unicode use area.
       See https://github.com/tonsky/FiraCode/issues/211.
+
+      Use https://gist.github.com/xieve/d5a01cc59896c3973cb16df9ba8d30d4 script
+      to patch fira code with current version.
     '';
     license = licenses.ofl;
-    maintainers = [ maintainers.Profpatsch ];
+    maintainers = [ maintainers.Profpatsch maintainers.vonfry ];
     homepage = "https://github.com/tonsky/FiraCode/issues/211#issuecomment-239058632";
   };
 }
