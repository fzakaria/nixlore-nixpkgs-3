From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ghc-mod: 5.2.1.2 -> 5.3.0.0 Not broken anymore
Date: Fri, 14 Aug 2015 15:18:11 +0000
Message-ID: <9251.patch.31e4accdb177@nixpkgs.nixlore.dev>
In-Reply-To: <9251@nixpkgs.nixlore.dev>
References: <9251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9251/commits/31e4accdb177d1fc5e8f64f9eac6858bf100fd3f
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-7.10.x.nix              |  9 ---
 .../haskell-modules/hackage-packages.nix      | 67 ++++++++++---------
 2 files changed, 34 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index e78aa0e98397..7892eae8fac4 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -199,15 +199,6 @@ self: super: {
   pell = dontDistribute super.pell;
   quadratic-irrational = dontDistribute super.quadratic-irrational;
 
-  # https://github.com/kazu-yamamoto/ghc-mod/issues/437
-  ghc-mod = markBroken super.ghc-mod;
-  HaRe = dontDistribute super.HaRe;
-  ghc-imported-from = dontDistribute super.ghc-imported-from;
-  git-vogue = dontDistribute super.git-vogue;
-  haskell-token-utils = dontDistribute super.haskell-token-utils;
-  hbb = dontDistribute super.hbb;
-  hsdev = dontDistribute super.hsdev;
-
   # https://github.com/lymar/hastache/issues/47
   hastache = dontCheck super.hastache;
 
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 27345770034a..81f096d3457a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -55249,39 +55249,40 @@ self: {
      }) {};
 
   "ghc-mod" = callPackage
-    ({ mkDerivation, async, base, Cabal, containers, data-default
-     , deepseq, directory, djinn-ghc, doctest, filepath, ghc, ghc-paths
-     , ghc-syb-utils, haskell-src-exts, hlint, hspec, io-choice
-     , monad-control, monad-journal, mtl, old-time, pretty, process
-     , split, syb, temporary, text, time, transformers
-     , transformers-base
-     }:
-     mkDerivation {
-       pname = "ghc-mod";
-       version = "5.2.1.2";
-       sha256 = "11wnrdb6blw169w6kd49ax9h1r9qkka5329lmdhimvki8amv8riv";
-       isLibrary = true;
-       isExecutable = true;
-       libraryHaskellDepends = [
-         base Cabal containers deepseq directory djinn-ghc filepath ghc
-         ghc-paths ghc-syb-utils haskell-src-exts hlint io-choice
-         monad-control monad-journal mtl old-time pretty process split syb
-         temporary text time transformers transformers-base
-       ];
-       executableHaskellDepends = [
-         async base containers data-default directory filepath ghc mtl
-         old-time pretty process split time
-       ];
-       testHaskellDepends = [
-         base Cabal containers deepseq directory djinn-ghc doctest filepath
-         ghc ghc-paths ghc-syb-utils haskell-src-exts hlint hspec io-choice
-         monad-control monad-journal mtl old-time pretty process split syb
-         temporary text time transformers transformers-base
-       ];
-       homepage = "http://www.mew.org/~kazu/proj/ghc-mod/";
-       description = "Happy Haskell Programming";
-       license = stdenv.lib.licenses.bsd3;
-     }) {};
+    ({ mkDerivation, async, base, bytestring, cabal-helper, cereal
+    , containers, deepseq, directory, djinn-ghc, doctest, emacs
+    , fclabels, filepath, ghc, ghc-paths, ghc-syb-utils
+    , haskell-src-exts, hlint, hspec, monad-control, monad-journal, mtl
+    , old-time, pretty, process, split, stdenv, syb, temporary, text
+    , time, transformers, transformers-base
+    }:
+    mkDerivation {
+    pname = "ghc-mod";
+    version = "5.3.0.0";
+    sha256 = "1ypy2nc3lsxldpm8kvpk3gsgkmrv3q59qyi1pd0fs4pkdr53a0zx";
+    isLibrary = true;
+    isExecutable = true;
+    libraryHaskellDepends = [
+        async base bytestring cabal-helper cereal containers deepseq
+        directory djinn-ghc fclabels filepath ghc ghc-paths ghc-syb-utils
+        haskell-src-exts hlint monad-control monad-journal mtl old-time
+        pretty process split syb temporary text time transformers
+        transformers-base
+    ];
+    executableHaskellDepends = [
+        # async base bytestring cabal-helper cereal containers deepseq
+        # directory djinn-ghc fclabels filepath ghc ghc-paths ghc-syb-utils
+        # haskell-src-exts hlint monad-control monad-journal mtl old-time
+        # pretty process split syb temporary text time transformers
+        # transformers-base
+        async base containers directory filepath ghc mtl
+        old-time pretty process split time
+    ];
+    testHaskellDepends = [ base doctest hspec ];
+    homepage = "http://www.mew.org/~kazu/proj/ghc-mod/";
+    description = "Happy Haskell Programming";
+    license = stdenv.lib.licenses.agpl3;
+    }) {};
 
   "ghc-mtl" = callPackage
     ({ mkDerivation, base, exceptions, extensible-exceptions, ghc, mtl
