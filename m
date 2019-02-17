From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] texlive.combine: allow dependencies for python scripts
Date: Sun, 17 Feb 2019 10:09:15 +0000
Message-ID: <55933.patch.e6fd6ac08d59@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933/commits/e6fd6ac08d59e86b26c0e503966ebe39aebcff2d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/combine.nix | 38 +++++++++++++++++--
 .../tools/typesetting/tex/texlive/default.nix |  4 +-
 2 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index ea2926748198..2bca4979ae75 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -24,11 +24,37 @@ let
     # extra interpreters needed for shebangs, based on 2015 schemes "medium" and "tetex"
     # (omitted tk needed in pname == "epspdf", bin/epspdftk)
     pkgNeedsPython = pkg: pkg.tlType == "run" && lib.elem pkg.pname
-      [ "de-macro" "pythontex" "dviasm" "texliveonfly" ];
+      [ "de-macro" "pygmentex" "pythontex" "dviasm" "texliveonfly" ];
     pkgNeedsRuby = pkg: pkg.tlType == "run" && pkg.pname == "match-parens";
+    # extra Python modules
+    extraPythonModules.pygmentex = with python.pkgs; [ pygments chardet ];
+    extraPythonModules.pythontex = with python.pkgs; [ pygments ];
     extraInputs =
       lib.optional (lib.any pkgNeedsPython splitBin.wrong) python
       ++ lib.optional (lib.any pkgNeedsRuby splitBin.wrong) ruby;
+
+    extraPythonInputs =
+      lib.unique (lib.concatMap (pkg: extraPythonModules.${pkg.pname} or [])
+                                splitBin.wrong);
+
+    pythonPathScript = writeScript "python-path" ''
+      #! ${stdenv.shell}
+      # find the python path needed by a python script
+      target="$1"
+      dir="$(dirname $target)"
+      package="$(basename $dir)"
+      declare -A my_map
+      ${lib.concatStringsSep "\n"
+        (map
+          (pkg:
+            "my_map[" + pkg.pname + "]=" +
+            lib.concatStringsSep ":" (
+              lib.optional (pkgNeedsPython pkg) "$dir" ++
+              lib.optionals (lib.hasAttr pkg.pname extraPythonModules)
+                            (map (p: p + "/" + python.sitePackages) extraPythonModules.${pkg.pname})))
+          splitBin.wrong)}
+      echo ''${my_map[$package]}
+    '';
   };
 
   mkUniquePkgs = pkgs: fastUnique (a: b: a < b) # highlighting hack: >
@@ -43,7 +69,9 @@ in buildEnv {
   ignoreCollisions = false;
   paths = pkgList.nonbin;
 
-  buildInputs = [ makeWrapper ] ++ pkgList.extraInputs;
+  buildInputs = [ makeWrapper python.pkgs.wrapPython ]
+                ++ pkgList.extraInputs
+                ++ pkgList.extraPythonInputs;
 
   postBuild = ''
     cd "$out"
@@ -153,9 +181,13 @@ in buildEnv {
 
       echo -n "Wrapping '$link'"
       rm "$link"
+
+      local EXTRA_PYTHONPATH="$(${pkgList.pythonPathScript} $target)"
+
       makeWrapper "$target" "$link" \
         --prefix PATH : "$out/bin:${perl}/bin" \
-        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive"
+        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive" \
+        --prefix PYTHONPATH : "$EXTRA_PYTHONPATH"
 
       # avoid using non-nix shebang in $target by calling interpreter
       if [[ "$(head -c 2 "$target")" = "#!" ]]; then
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 4904a60822a0..5e513be946e4 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -2,7 +2,7 @@
   - source: ../../../../../doc/languages-frameworks/texlive.xml
   - current html: http://nixos.org/nixpkgs/manual/#sec-language-texlive
 */
-{ stdenv, lib, fetchurl, runCommand, writeText, buildEnv
+{ stdenv, lib, fetchurl, runCommand, writeText, writeScript, buildEnv
 , callPackage, ghostscriptX, harfbuzz, poppler_min
 , makeWrapper, python, ruby, perl
 , useFixedHashes ? true
@@ -24,7 +24,7 @@ let
 
   # function for creating a working environment from a set of TL packages
   combine = import ./combine.nix {
-    inherit bin combinePkgs buildEnv fastUnique lib makeWrapper writeText
+    inherit bin combinePkgs buildEnv fastUnique lib makeWrapper writeText writeScript
       stdenv python ruby perl;
     ghostscript = ghostscriptX; # could be without X, probably, but we use X above
   };
