From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: fix latexindent runtime
Date: Wed, 23 Jan 2019 23:30:54 +0000
Message-ID: <54518.patch.546a801842f1@nixpkgs.nixlore.dev>
In-Reply-To: <54518@nixpkgs.nixlore.dev>
References: <54518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54518/commits/546a801842f1ec4fc2d038c2a211469d5b6d9ef4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves: #54452
---
 pkgs/tools/typesetting/tex/texlive/combine.nix | 16 +++++++++++++++-
 pkgs/tools/typesetting/tex/texlive/default.nix |  4 ++--
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
index ea2926748198..1524f09bc351 100644
--- a/pkgs/tools/typesetting/tex/texlive/combine.nix
+++ b/pkgs/tools/typesetting/tex/texlive/combine.nix
@@ -29,12 +29,21 @@ let
     extraInputs =
       lib.optional (lib.any pkgNeedsPython splitBin.wrong) python
       ++ lib.optional (lib.any pkgNeedsRuby splitBin.wrong) ruby;
+
+    latexindentPerlPackages = with perlPackages;
+      lib.closePropagation [
+        FileHomeDir LogDispatch LogLog4perl UnicodeLineBreak YAMLTiny
+      ];
+    latexindentExtraPerl5Lib =
+      lib.makeSearchPath perlPackages.perl.libPrefix latexindentPerlPackages;
   };
 
   mkUniquePkgs = pkgs: fastUnique (a: b: a < b) # highlighting hack: >
     # here we deal with those dummy packages needed for hyphenation filtering
     (map (p: if lib.isDerivation p then p.outPath else "") pkgs);
 
+  inherit (perlPackages) perl;
+
 in buildEnv {
   name = "texlive-${extraName}-${bin.texliveYear}";
 
@@ -151,11 +160,16 @@ in buildEnv {
       # skip simple local symlinks; mktexfmt in particular
       echo "$target" | grep / > /dev/null || continue;
 
+      local EXTRA_PERL5LIB=
+      if [[ "$link" == *"latexindent"* ]]; then
+        EXTRA_PERL5LIB=":${pkgList.latexindentExtraPerl5Lib}"
+      fi
+
       echo -n "Wrapping '$link'"
       rm "$link"
       makeWrapper "$target" "$link" \
         --prefix PATH : "$out/bin:${perl}/bin" \
-        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive"
+        --prefix PERL5LIB : "$out/share/texmf/scripts/texlive$EXTRA_PERL5LIB"
 
       # avoid using non-nix shebang in $target by calling interpreter
       if [[ "$(head -c 2 "$target")" = "#!" ]]; then
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 4904a60822a0..11094eb68f69 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -4,7 +4,7 @@
 */
 { stdenv, lib, fetchurl, runCommand, writeText, buildEnv
 , callPackage, ghostscriptX, harfbuzz, poppler_min
-, makeWrapper, python, ruby, perl
+, makeWrapper, python, ruby, perlPackages
 , useFixedHashes ? true
 , recurseIntoAttrs
 }:
@@ -25,7 +25,7 @@ let
   # function for creating a working environment from a set of TL packages
   combine = import ./combine.nix {
     inherit bin combinePkgs buildEnv fastUnique lib makeWrapper writeText
-      stdenv python ruby perl;
+      stdenv python ruby perlPackages;
     ghostscript = ghostscriptX; # could be without X, probably, but we use X above
   };
 
