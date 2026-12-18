From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: build grammars into static archives under pkgsStatic
Date: Fri, 18 Dec 2026 18:03:00 +0000
Message-ID: <604332.patch.1a0fec32df0c@nixpkgs.nixlore.dev>
In-Reply-To: <604332@nixpkgs.nixlore.dev>
References: <604332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604332/commits/1a0fec32df0cc348a8d036f5972b1f710ef16e74
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/tr/tree-sitter/grammars/README.md |  8 ++++-
 .../tr/tree-sitter/grammars/build-grammar.nix | 29 ++++++++++++++++---
 pkgs/by-name/tr/tree-sitter/package.nix       | 22 ++++++++++++--
 3 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/grammars/README.md b/pkgs/by-name/tr/tree-sitter/grammars/README.md
index 623c581c63ec..281b21b68279 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/README.md
+++ b/pkgs/by-name/tr/tree-sitter/grammars/README.md
@@ -167,7 +167,13 @@ builtins.attrValues pkgs.tree-sitter-grammars.derivations
 
 ## Building WebAssembly Parsers
 
-`buildGrammar` builds a native `$out/parser`.
+`buildGrammar` builds a native `$out/parser` shared object.
+On static package sets it installs a `$out/lib/libtree-sitter-<language>.a` archive instead, since shared objects cannot be built there:
+
+```nix
+pkgsStatic.tree-sitter.builtGrammars.tree-sitter-c
+```
+
 To build grammars as WebAssembly instead, use the `wasm32-wasip1` cross package set, which installs `$out/parser.wasm`:
 
 ```nix
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
index 177c031e1d62..6c96aad6d60a 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
@@ -18,7 +18,13 @@
 
 let
   isWasi = stdenv.hostPlatform.isWasi;
-  parserOutput = if isWasi then "parser.wasm" else "parser";
+  parserOutput =
+    if isWasi then
+      "parser.wasm"
+    else if stdenv.hostPlatform.isStatic then
+      "lib/libtree-sitter-${language}.a"
+    else
+      "parser";
   exportSymbol = "tree_sitter_${lib.replaceStrings [ "-" ] [ "_" ] language}";
 in
 stdenv.mkDerivation (
@@ -60,7 +66,10 @@ stdenv.mkDerivation (
       inherit language;
     };
 
-    stripDebugList = [ "parser" ];
+    stripDebugList = [
+      "parser"
+      "lib"
+    ];
 
     # Not all tree-sitter.json files follow the schema. If they're invalid,
     # remove them. Note: these tree-sitter.json files are not validated here,
@@ -131,6 +140,19 @@ stdenv.mkDerivation (
             -nostdlib
           runHook postBuild
         ''
+      else if stdenv.hostPlatform.isStatic then
+        ''
+          runHook preBuild
+          if [[ -e src/scanner.cc ]]; then
+            $CXX -fPIC -c src/scanner.cc -o scanner.o $CXXFLAGS
+          elif [[ -e src/scanner.c ]]; then
+            $CC -fPIC -c src/scanner.c -o scanner.o $CFLAGS
+          fi
+          $CC -fPIC -c src/parser.c -o parser.o $CFLAGS
+          mkdir -p "$(dirname "${parserOutput}")"
+          $AR rcs ${parserOutput} *.o
+          runHook postBuild
+        ''
       else
         ''
           runHook preBuild
@@ -147,8 +169,7 @@ stdenv.mkDerivation (
 
     installPhase = ''
       runHook preInstall
-      mkdir $out
-      mv ${parserOutput} $out/
+      install -D ${parserOutput} $out/${parserOutput}
       if [[ -f tree-sitter.json ]]; then
         cp tree-sitter.json $out/
       fi
diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 9f37aec7c971..dea63b46cdb9 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -225,11 +225,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ''
     # when building on static platforms:
     # 1. remove the `libtree-sitter.$(SOEXT)` step from `all`
-    # 2. remove references to shared object files in the Makefile
+    # 2. remove the shared-object install recipes.
     + lib.optionalString stdenv.hostPlatform.isStatic ''
       substituteInPlace ./Makefile \
           --replace-fail 'all: libtree-sitter.a libtree-sitter.$(SOEXT) tree-sitter.pc' 'all: libtree-sitter.a tree-sitter.pc'
-      sed -i '/^install:/,/^uninstall:/ { /$(SOEXT/d; }' ./Makefile
+      sed -i -e '/install -m755 libtree-sitter.$(SOEXT)/d' \
+             -e '/ln -sf libtree-sitter.$(SOEXT/d' ./Makefile
     ''
     # rquickjs-sys passes the raw rust target to clang, which does not know riscv64gc
     + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
@@ -330,6 +331,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
           test ! -e ${grammar}/parser
           touch $out
         '';
+    }
+    # wasm targets also report `isStatic`, but build `parser.wasm`, not an archive.
+    // lib.optionalAttrs (stdenv.hostPlatform.isStatic && !isWasi) {
+      staticGrammar =
+        let
+          grammar = builtGrammars.tree-sitter-nix;
+        in
+        runCommand "tree-sitter-static-grammar-test"
+          { nativeBuildInputs = [ buildPackages.binutils-unwrapped ]; }
+          ''
+            test -f ${grammar}/lib/libtree-sitter-nix.a
+            # Static archives start with the "!<arch>\n" magic.
+            test "$(head -c8 ${grammar}/lib/libtree-sitter-nix.a)" = '!<arch>'
+            test ! -e ${grammar}/parser
+            "${stdenv.cc.targetPrefix}nm" ${grammar}/lib/libtree-sitter-nix.a | grep -q ' T tree_sitter_nix$'
+            touch $out
+          '';
     };
   };
 
