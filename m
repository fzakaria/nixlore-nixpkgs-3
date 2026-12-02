From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isabelle-components.isabelle-linter: 2025-2-1.0.0 -> 2026-1.0.0
Date: Wed, 02 Dec 2026 22:02:40 +0000
Message-ID: <596822.patch.27bc9a82d09b@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/27bc9a82d09bb348d921eeafc1a64e9c598dce01
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan van Brügge <supermanitu@gmail.com>
Co-authored-by: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 .../isabelle-linter-command-range.patch        | 11 -----------
 .../is/isabelle/components/isabelle-linter.nix | 18 ++++++------------
 2 files changed, 6 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch

diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch b/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
deleted file mode 100644
index 06186b19d2bb..000000000000
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter-command-range.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/linter_base/src/token_markup.scala
-+++ b/linter_base/src/token_markup.scala
-@@ -114,6 +114,8 @@
-               val span = Command_Span.Span(Command_Span.Ignored_Span, trees.flatMap(map_tokens))
-               reduce(
-                 start + XML.text_length(trees), body1.drop(trees.length - 1), res :+ (span, start))
-+            case XML.Elem(Markup(Markup.COMMAND_RANGE, _), trees) =>
-+              reduce(start, trees ::: body1, res)
-             case t =>
-               find_span(t) match {
-               case Some(arg) if XML.content(t) == arg.name =>
diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index 3941a0d78033..394cb7d1a36a 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -5,23 +5,17 @@
   isabelle,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "isabelle-linter";
-  version = "2025-2-1.0.0";
+  version = "2026-1.0.0";
 
   src = fetchFromGitHub {
     owner = "isabelle-prover";
     repo = "isabelle-linter";
-    rev = "Isabelle2025-2-v1.0.0";
-    hash = "sha256-V6Bnxyq/WI6U0sVBHA/vFOI0U3Vd5/GLCxbeWVitm8I=";
+    rev = "Isabelle2026-v1.0.0";
+    hash = "sha256-9VDmFGtKSDN5nGlEmFMGPL7CvR4Dh9d15EDcHmNZSRY=";
   };
 
-  patches = [
-    # Isabelle2025-2 wraps markup in command_range; without the patch then the
-    # commands are ignored span and `isabelle lint` doesn't print anything
-    ./isabelle-linter-command-range.patch
-  ];
-
   nativeBuildInputs = [ isabelle ];
 
   buildPhase = ''
@@ -31,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   installPhase = ''
-    dir=$out/share/Isabelle${isabelle.version}/contrib/${pname}-${version}
+    dir=$out/${isabelle.homeDir}/contrib/${finalAttrs.pname}-${finalAttrs.version}
     mkdir -p $dir
     cp -r * $dir/
   '';
@@ -47,4 +41,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
-}
+})
