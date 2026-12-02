From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] isabelle-components.isabelle-linter: 2025-2-1.0.0 -> 2026-1.0.0
Date: Wed, 02 Dec 2026 22:02:40 +0000
Message-ID: <596822.patch.f5c999bf3cad@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/f5c999bf3cad6b450330770b76eef33519e4b47b
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan van Brügge <supermanitu@gmail.com>
Co-authored-by: sempiternal-aurora <78790545+sempiternal-aurora@users.noreply.github.com>
---
 .../isabelle-linter-command-range.patch       | 11 ---
 .../isabelle/components/isabelle-linter.nix   | 18 ++--
 pkgs/by-name/is/isabelle/package.nix          | 82 +++++++++++--------
 3 files changed, 55 insertions(+), 56 deletions(-)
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
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index e42d6b5b7083..5628a128c56f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   fetchpatch,
   fetchFromGitHub,
+  gcc14Stdenv,
   coreutils,
   net-tools,
   openjdk25,
@@ -63,37 +64,52 @@ let
     '';
   };
 
-  vampire' = vampire.override {
-    enableZ3 = false;
-  };
-
-  cvc5' =
-    (cvc5.override {
-      libpoly = libpoly.overrideAttrs {
-        version = "0.2.0";
-        __intentionallyOverridingVersion = true;
-      };
-      symfpu = symfpu.overrideAttrs {
-        version = "0-unstable-2019-05-17";
-        __intentionallyOverridingVersion = true;
-      };
+  # Isabelle uses a branch of vampire that is not in the normal release line
+  # that adds support for higher order goals
+  vampireStdenv = if stdenv.hostPlatform.isLinux then gcc14Stdenv else stdenv;
+  vampire' =
+    (vampire.override {
+      stdenv = vampireStdenv;
+      enableZ3 = false;
     }).overrideAttrs
       (old: {
-        version = "1.2.0";
+        pname = "vampire-for-isabelle";
+        version = "4.8";
+
         src = fetchFromGitHub {
-          owner = "cvc5";
-          repo = "cvc5";
-          tag = "cvc5-1.2.0";
-          hash = "sha256-Um1x+XgQ5yWSoqtx1ZWbVAnNET2C4GVasIbn0eNfico=";
+          owner = "vprover";
+          repo = "vampire";
+          tag = "v4.8HO4Sledgahammer";
+          hash = "sha256-CmppaGa4M9tkE1b25cY1LSPFygJy5yV4kpHKbPqvcVE=";
         };
-        patches = (old.patches or [ ]) ++ [
-          (fetchpatch {
-            url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
-            hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
-          })
+
+        patches = [ ./vampire-add-install-directive.patch ];
+
+        postInstall = ''
+          mv $out/bin/vampire_rel $out/bin/vampire
+        '';
+
+        cmakeFlags = old.cmakeFlags ++ [
+          (lib.cmakeFeature "CMAKE_BUILD_HOL" "On")
         ];
       });
 
+  cvc5' = cvc5.overrideAttrs (old: {
+    version = "1.3.4";
+    src = fetchFromGitHub {
+      owner = "cvc5";
+      repo = "cvc5";
+      tag = "cvc5-1.3.4";
+      hash = "sha256-PZcOArSTyJzyd2DKT8K0aFC4RlVXgTCnkoU0f08KPfY=";
+    };
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "https://github.com/cvc5/cvc5/commit/afabed488b81710676fa81df408989d550779988.patch";
+        hash = "sha256-uNq9sUD/46RtprCRby1UqRQwHXNJNR1wc0uTSiE5yDQ=";
+      })
+    ];
+  });
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "isabelle";
@@ -147,11 +163,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.dirname}${lib.optionalString stdenv.hostPlatform.isDarwin ".app"}";
 
-  # The z3 version isabelle uses is only built for x86_64
-  # even though it can work on apple-silicon with rosetta, leave this up to the user
-  # TODO: revert me to be on all platforms but aarch64-linux on Isabelle2026
-  # They managed to rebuild z3 for aarch64-darwin for Isabelle2026
-  doCheck = stdenv.hostPlatform.isx86_64;
+  # The z3 version isabelle uses is built for x86_64 and macOS
+  doCheck = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isDarwin;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
   postUnpack = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -290,7 +303,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # icon
     mkdir -p "$out/share/icons/hicolor/isabelle/apps"
-    cp "$out/share/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+    cp "$out/${finalAttrs.passthru.homeDir}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
 
     runHook postInstall
   '';
@@ -311,6 +324,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    homeDir =
+      "share/${finalAttrs.dirname}"
+      + lib.optionalString stdenv.hostPlatform.isDarwin "/Contents/Resources";
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
     vampire = vampire';
@@ -320,7 +336,7 @@ stdenv.mkDerivation (finalAttrs: {
       f:
       let
         isabelle = finalAttrs.finalPackage;
-        base = "$out/share/${isabelle.dirname}";
+        base = "$out/${isabelle.homeDir}";
         components = f isabelle-components;
       in
       symlinkJoin {
@@ -332,9 +348,9 @@ stdenv.mkDerivation (finalAttrs: {
 
           cd ${base}
           rm bin/*
-          cp ${isabelle}/share/${isabelle.dirname}/bin/* bin/
+          cp ${isabelle}/${isabelle.homeDir}/bin/* bin/
           rm etc/components
-          cat ${isabelle}/share/${isabelle.dirname}/etc/components > etc/components
+          cat ${isabelle}/${isabelle.homeDir}/etc/components > etc/components
 
           export HOME=$TMP
           bin/isabelle install $out/bin
