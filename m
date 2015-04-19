From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Remove obsolete entries from pkgs/development/tools/haskell.
Date: Sun, 19 Apr 2015 17:01:02 +0000
Message-ID: <7465.patch.11bf7502ccbc@nixpkgs.nixlore.dev>
In-Reply-To: <7465@nixpkgs.nixlore.dev>
References: <7465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7465/commits/11bf7502ccbc0fc1943f5f87594a2ec697548b2d
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/BNFC/default.nix            | 25 ------------
 .../tools/haskell/DrIFT/default.nix           | 18 ---------
 .../tools/haskell/PastePipe/default.nix       | 19 ---------
 .../tools/haskell/SourceGraph/default.nix     | 23 -----------
 .../tools/haskell/c2hs/default.nix            | 24 -----------
 .../tools/haskell/c2hsc/default.nix           | 22 ----------
 .../tools/haskell/cabal-bounds/default.nix    | 27 -------------
 .../tools/haskell/cabal-db/default.nix        | 22 ----------
 .../tools/haskell/cabal-delete/default.nix    | 36 -----------------
 .../tools/haskell/cabal-ghci/default.nix      | 18 ---------
 .../tools/haskell/cabal-meta/default.nix      | 20 ----------
 .../tools/haskell/cabal2ghci/default.nix      | 23 -----------
 .../tools/haskell/cake3/default.nix           | 25 ------------
 .../tools/haskell/codex/default.nix           | 26 ------------
 .../haskell/ghc-events-analyze/default.nix    | 24 -----------
 .../tools/haskell/ghc-gc-tune/default.nix     | 18 ---------
 .../tools/haskell/ghcid/default.nix           | 24 -----------
 .../tools/haskell/graphmod/default.nix        | 18 ---------
 .../tools/haskell/happy-meta/default.nix      | 16 --------
 .../tools/haskell/haskdogs/default.nix        | 18 ---------
 .../tools/haskell/haskell-docs/default.nix    | 26 ------------
 .../tools/haskell/hasktags/default.nix        | 19 ---------
 .../tools/haskell/hdevtools/default.nix       | 17 --------
 .../tools/haskell/hlint/default.nix           | 23 -----------
 .../tools/haskell/hobbes/default.nix          | 18 ---------
 .../tools/haskell/hp2any-manager/default.nix  | 24 -----------
 .../tools/haskell/hsb2hs/default.nix          | 17 --------
 .../tools/haskell/hscolour/default.nix        | 17 --------
 .../tools/haskell/hscope/default.nix          | 23 -----------
 .../tools/haskell/hslogger/default.nix        | 18 ---------
 .../tools/haskell/ihaskell/default.nix        | 40 -------------------
 .../tools/haskell/jailbreak-cabal/default.nix | 18 ---------
 .../tools/haskell/keter/default.nix           | 33 ---------------
 .../tools/haskell/liquid-fixpoint/default.nix | 26 ------------
 .../tools/haskell/liquidhaskell/default.nix   | 32 ---------------
 .../tools/haskell/packdeps/default.nix        | 19 ---------
 .../tools/haskell/packunused/default.nix      | 23 -----------
 .../tools/haskell/pointfree/default.nix       | 19 ---------
 .../tools/haskell/pointful/default.nix        | 18 ---------
 .../tools/haskell/profiteur/default.nix       | 24 -----------
 .../tools/haskell/rehoo/default.nix           | 21 ----------
 .../tools/haskell/splot/default.nix           | 22 ----------
 .../tools/haskell/threadscope/default.nix     | 24 -----------
 .../tools/haskell/timeplot/default.nix        | 24 -----------
 .../development/tools/haskell/una/default.nix | 18 ---------
 .../tools/haskell/uuagc/bootstrap.nix         | 18 ---------
 .../development/tools/haskell/uuagc/cabal.nix | 16 --------
 .../tools/haskell/uuagc/default.nix           | 18 ---------
 48 files changed, 1061 deletions(-)
 delete mode 100644 pkgs/development/tools/haskell/BNFC/default.nix
 delete mode 100644 pkgs/development/tools/haskell/DrIFT/default.nix
 delete mode 100644 pkgs/development/tools/haskell/PastePipe/default.nix
 delete mode 100644 pkgs/development/tools/haskell/SourceGraph/default.nix
 delete mode 100644 pkgs/development/tools/haskell/c2hs/default.nix
 delete mode 100644 pkgs/development/tools/haskell/c2hsc/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal-bounds/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal-db/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal-delete/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal-ghci/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal-meta/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cabal2ghci/default.nix
 delete mode 100644 pkgs/development/tools/haskell/cake3/default.nix
 delete mode 100644 pkgs/development/tools/haskell/codex/default.nix
 delete mode 100644 pkgs/development/tools/haskell/ghc-events-analyze/default.nix
 delete mode 100644 pkgs/development/tools/haskell/ghc-gc-tune/default.nix
 delete mode 100644 pkgs/development/tools/haskell/ghcid/default.nix
 delete mode 100644 pkgs/development/tools/haskell/graphmod/default.nix
 delete mode 100644 pkgs/development/tools/haskell/happy-meta/default.nix
 delete mode 100644 pkgs/development/tools/haskell/haskdogs/default.nix
 delete mode 100644 pkgs/development/tools/haskell/haskell-docs/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hasktags/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hdevtools/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hlint/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hobbes/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hp2any-manager/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hsb2hs/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hscolour/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hscope/default.nix
 delete mode 100644 pkgs/development/tools/haskell/hslogger/default.nix
 delete mode 100644 pkgs/development/tools/haskell/ihaskell/default.nix
 delete mode 100644 pkgs/development/tools/haskell/jailbreak-cabal/default.nix
 delete mode 100644 pkgs/development/tools/haskell/keter/default.nix
 delete mode 100644 pkgs/development/tools/haskell/liquid-fixpoint/default.nix
 delete mode 100644 pkgs/development/tools/haskell/liquidhaskell/default.nix
 delete mode 100644 pkgs/development/tools/haskell/packdeps/default.nix
 delete mode 100644 pkgs/development/tools/haskell/packunused/default.nix
 delete mode 100644 pkgs/development/tools/haskell/pointfree/default.nix
 delete mode 100644 pkgs/development/tools/haskell/pointful/default.nix
 delete mode 100644 pkgs/development/tools/haskell/profiteur/default.nix
 delete mode 100644 pkgs/development/tools/haskell/rehoo/default.nix
 delete mode 100644 pkgs/development/tools/haskell/splot/default.nix
 delete mode 100644 pkgs/development/tools/haskell/threadscope/default.nix
 delete mode 100644 pkgs/development/tools/haskell/timeplot/default.nix
 delete mode 100644 pkgs/development/tools/haskell/una/default.nix
 delete mode 100644 pkgs/development/tools/haskell/uuagc/bootstrap.nix
 delete mode 100644 pkgs/development/tools/haskell/uuagc/cabal.nix
 delete mode 100644 pkgs/development/tools/haskell/uuagc/default.nix

diff --git a/pkgs/development/tools/haskell/BNFC/default.nix b/pkgs/development/tools/haskell/BNFC/default.nix
deleted file mode 100644
index 4a2ed055cf8f..000000000000
--- a/pkgs/development/tools/haskell/BNFC/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, alex, deepseq, doctest, filepath, happy, hspec, HUnit, mtl
-, QuickCheck, temporary
-}:
-
-cabal.mkDerivation (self: {
-  pname = "BNFC";
-  version = "2.7.1";
-  sha256 = "1n9l64wzga3i7ifh2k5rwhxp60gb0av5fszygw5mvr31r64cf4fp";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ deepseq filepath mtl ];
-  testDepends = [
-    deepseq doctest filepath hspec HUnit mtl QuickCheck temporary
-  ];
-  buildTools = [ alex happy ];
-  meta = {
-    homepage = "http://bnfc.digitalgrammars.com/";
-    description = "A compiler front-end generator";
-    license = self.stdenv.lib.licenses.gpl2;
-    platforms = self.ghc.meta.platforms;
-    maintainers = with self.stdenv.lib.maintainers; [ andres simons ];
-  };
-})
diff --git a/pkgs/development/tools/haskell/DrIFT/default.nix b/pkgs/development/tools/haskell/DrIFT/default.nix
deleted file mode 100644
index 6f0f8fb0c600..000000000000
--- a/pkgs/development/tools/haskell/DrIFT/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath, random }:
-
-cabal.mkDerivation (self: {
-  pname = "DrIFT";
-  version = "2.4.2";
-  sha256 = "1w0wfmrjifidl2qz998ig07afd4p6yp890lwl8as57bay490nakl";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ filepath random ];
-  meta = {
-    homepage = "http://repetae.net/computer/haskell/DrIFT/";
-    description = "Program to derive type class instances";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/PastePipe/default.nix b/pkgs/development/tools/haskell/PastePipe/default.nix
deleted file mode 100644
index 9d967c30f1cf..000000000000
--- a/pkgs/development/tools/haskell/PastePipe/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cmdargs, HTTP, network, networkUri }:
-
-cabal.mkDerivation (self: {
-  pname = "PastePipe";
-  version = "1.7";
-  sha256 = "0had11n44y7zjhhymdbvahwmxcxxrbxy7c9jxijhw3n7xqhdmva0";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ cmdargs HTTP network networkUri ];
-  meta = {
-    homepage = "http://github.com/Fuuzetsu/pastepipe";
-    description = "CLI for pasting to lpaste.net";
-    license = self.stdenv.lib.licenses.gpl3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = with self.stdenv.lib.maintainers; [ fuuzetsu ];
-  };
-})
diff --git a/pkgs/development/tools/haskell/SourceGraph/default.nix b/pkgs/development/tools/haskell/SourceGraph/default.nix
deleted file mode 100644
index 0ce5872d26a2..000000000000
--- a/pkgs/development/tools/haskell/SourceGraph/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, fgl, filepath, Graphalyze, graphviz, haskellSrcExts
-, mtl, multiset, random
-}:
-
-cabal.mkDerivation (self: {
-  pname = "SourceGraph";
-  version = "0.7.0.6";
-  sha256 = "03psglm6xyqvcgnbimidafy51kwpipk5q6s8ip5vhjm2d5makkhm";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    Cabal fgl filepath Graphalyze graphviz haskellSrcExts mtl multiset
-    random
-  ];
-  meta = {
-    description = "Static code analysis using graph-theoretic techniques";
-    license = "GPL";
-    platforms = self.ghc.meta.platforms;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/tools/haskell/c2hs/default.nix b/pkgs/development/tools/haskell/c2hs/default.nix
deleted file mode 100644
index 830283d6420a..000000000000
--- a/pkgs/development/tools/haskell/c2hs/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, dlist, filepath, HUnit, languageC, shelly, testFramework
-, testFrameworkHunit, text, transformers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "c2hs";
-  version = "0.20.1";
-  sha256 = "1w2w9zxirzjd5lniwqakq59glgsh4mw3565x2l9qrin0bfjxkn3h";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ dlist filepath languageC ];
-  testDepends = [
-    filepath HUnit shelly testFramework testFrameworkHunit text
-    transformers
-  ];
-  meta = {
-    homepage = "https://github.com/haskell/c2hs";
-    description = "C->Haskell FFI tool that gives some cross-language type safety";
-    license = self.stdenv.lib.licenses.gpl2;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/c2hsc/default.nix b/pkgs/development/tools/haskell/c2hsc/default.nix
deleted file mode 100644
index cf56c0bf545f..000000000000
--- a/pkgs/development/tools/haskell/c2hsc/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cmdargs, filepath, HStringTemplate, languageC, mtl, split
-, transformers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "c2hsc";
-  version = "0.6.5";
-  sha256 = "0c5hzi4nw9n3ir17swbwymkymnpiw958z8r2hw6656ijwqkxvzgd";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    cmdargs filepath HStringTemplate languageC mtl split transformers
-  ];
-  meta = {
-    homepage = "https://github.com/jwiegley/c2hsc";
-    description = "Convert C API header files to .hsc and .hsc.helper.c files";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal-bounds/default.nix b/pkgs/development/tools/haskell/cabal-bounds/default.nix
deleted file mode 100644
index 0f10b13c5d11..000000000000
--- a/pkgs/development/tools/haskell/cabal-bounds/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, cabalInstall, cabalLenses, cmdargs, either
-, filepath, Glob, lens, strict, tasty, tastyGolden, transformers
-, unorderedContainers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "cabal-bounds";
-  version = "0.8.9";
-  sha256 = "1vprf6nsw3qnppqxcm5jwvwxyalkaq364xcmig54ma47rsk23nzk";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    Cabal cabalLenses cmdargs either lens strict transformers
-    unorderedContainers
-  ];
-  testDepends = [ filepath Glob tasty tastyGolden ];
-  buildTools = [ cabalInstall ];
-  jailbreak = true;
-  doCheck = false;
-  meta = {
-    description = "A command line program for managing the bounds/versions of the dependencies in a cabal file";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal-db/default.nix b/pkgs/development/tools/haskell/cabal-db/default.nix
deleted file mode 100644
index 61e3cbdd04c9..000000000000
--- a/pkgs/development/tools/haskell/cabal-db/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, ansiWlPprint, Cabal, filepath, mtl, optparseApplicative
-, tar, utf8String
-}:
-
-cabal.mkDerivation (self: {
-  pname = "cabal-db";
-  version = "0.1.11";
-  sha256 = "0kxj7xf0r1waxxi25g46a2wj43dcd3b1lkdn20l4r7m3r44y1nd7";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    ansiWlPprint Cabal filepath mtl optparseApplicative tar utf8String
-  ];
-  meta = {
-    homepage = "http://github.com/vincenthz/cabal-db";
-    description = "query tools for the local cabal database";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal-delete/default.nix b/pkgs/development/tools/haskell/cabal-delete/default.nix
deleted file mode 100644
index 7de6c0e6f1c2..000000000000
--- a/pkgs/development/tools/haskell/cabal-delete/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ cabal, fetchgit, bytestring ? null, containers ? null, directory ? null,
-  filepath, process ? null, attoparsec, ghcPaths, transformers }:
-
-let
-  tag = "0.5.2.0";
-in
-
-cabal.mkDerivation (self: {
-  pname = "cabal-delete";
-  version = "${tag}";
-  src = fetchgit {
-    url = git://github.com/iquiw/cabal-delete.git;
-    rev = "refs/tags/v${tag}";
-    sha256 = "1ap319isjg8bafm4jz2krfwvvg11hj5yk0g99a3l1a3a36hpdgzw";
-  };
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-      bytestring
-      containers
-      directory
-      filepath
-      process
-      attoparsec
-      ghcPaths
-      transformers
-  ];
-  meta = {
-    homepage = "https://github.com/iquiw/cabal-delete";
-    description = "Uninstall packages installed by cabal";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal-ghci/default.nix b/pkgs/development/tools/haskell/cabal-ghci/default.nix
deleted file mode 100644
index 389318978dac..000000000000
--- a/pkgs/development/tools/haskell/cabal-ghci/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, filepath }:
-
-cabal.mkDerivation (self: {
-  pname = "cabal-ghci";
-  version = "0.3";
-  sha256 = "1x7fpvvmr2mq7l960wgsijhyrdaiq3lnnl3z6drklc5p73pms8w6";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ Cabal filepath ];
-  meta = {
-    homepage = "http://github.com/atnnn/cabal-ghci";
-    description = "Set up ghci with options taken from a .cabal file";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal-meta/default.nix b/pkgs/development/tools/haskell/cabal-meta/default.nix
deleted file mode 100644
index 9dc0a4fb9af5..000000000000
--- a/pkgs/development/tools/haskell/cabal-meta/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, hspec, shelly, systemFileio, systemFilepath, text }:
-
-cabal.mkDerivation (self: {
-  pname = "cabal-meta";
-  version = "0.4.1.2";
-  sha256 = "17ln9j0n9rb0kbnp37fi9yaf932dacrdmf3jrp301r886kh2a7kk";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ shelly systemFileio systemFilepath text ];
-  testDepends = [ hspec shelly systemFilepath text ];
-  doCheck = false;
-  meta = {
-    homepage = "http://www.yesodweb.com/";
-    description = "build multiple packages at once";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cabal2ghci/default.nix b/pkgs/development/tools/haskell/cabal2ghci/default.nix
deleted file mode 100644
index deb9e8d18d98..000000000000
--- a/pkgs/development/tools/haskell/cabal2ghci/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, cmdargs, stylishHaskell, systemFileio
-, systemFilepath, text, unorderedContainers, yaml
-}:
-
-cabal.mkDerivation (self: {
-  pname = "cabal2ghci";
-  version = "0.0.1.1";
-  sha256 = "1fg3pr25f78a6b8nqxvxki4z3fvgx4i6zkmpl992a0iarycqdrsg";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    Cabal cmdargs stylishHaskell systemFileio systemFilepath text
-    unorderedContainers yaml
-  ];
-  jailbreak = true;
-  meta = {
-    description = "A tool to generate .ghci file from .cabal";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/cake3/default.nix b/pkgs/development/tools/haskell/cake3/default.nix
deleted file mode 100644
index fba7d2e4d2a6..000000000000
--- a/pkgs/development/tools/haskell/cake3/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, attoparsec, deepseq, filepath, haskellSrcMeta
-, languageJavascript, mimeTypes, monadloc, mtl, optparseApplicative
-, parsec, syb, systemFilepath, text, textFormat
-}:
-
-cabal.mkDerivation (self: {
-  pname = "cake3";
-  version = "0.5.2.0";
-  sha256 = "0wr797r7sg8f48r2pjl2nw70vcdkiamqghz2zpfr6awy9018fhgw";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    attoparsec deepseq filepath haskellSrcMeta languageJavascript
-    mimeTypes monadloc mtl optparseApplicative parsec syb
-    systemFilepath text textFormat
-  ];
-  meta = {
-    homepage = "https://github.com/grwlf/cake3";
-    description = "Third cake the Makefile EDSL";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/codex/default.nix b/pkgs/development/tools/haskell/codex/default.nix
deleted file mode 100644
index 902faca957f5..000000000000
--- a/pkgs/development/tools/haskell/codex/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, downloadCurl, either, filepath, hackageDb, machines
-, machinesDirectory, MissingH, monadLoops, monoTraversable, tar
-, text, transformers, yaml, zlib
-}:
-
-cabal.mkDerivation (self: {
-  pname = "codex";
-  version = "0.2.0.2";
-  sha256 = "0an043cmsxc296i90pv19d8xdl7fg2fvf026lx4rly7bwskzn99x";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    Cabal downloadCurl either filepath hackageDb machines
-    machinesDirectory MissingH monadLoops monoTraversable tar text
-    transformers yaml zlib
-  ];
-  jailbreak = true;
-  meta = {
-    homepage = "http://github.com/aloiscochard/codex";
-    description = "A ctags file generator for cabal project dependencies";
-    license = self.stdenv.lib.licenses.asl20;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/ghc-events-analyze/default.nix b/pkgs/development/tools/haskell/ghc-events-analyze/default.nix
deleted file mode 100644
index cbf871820ff8..000000000000
--- a/pkgs/development/tools/haskell/ghc-events-analyze/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, diagramsLib, diagramsSvg, filepath, ghcEvents, lens, mtl
-, optparseApplicative, parsec, SVGFonts, thLift, transformers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "ghc-events-analyze";
-  version = "0.2.1";
-  sha256 = "0lf063p2wj2d1hxb5hx4bcid3a3ni3g9x8sglm5q5kfbmdk7awj4";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    diagramsLib diagramsSvg filepath ghcEvents lens mtl
-    optparseApplicative parsec SVGFonts thLift transformers
-  ];
-  meta = {
-    description = "Analyze and visualize event logs";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/tools/haskell/ghc-gc-tune/default.nix b/pkgs/development/tools/haskell/ghc-gc-tune/default.nix
deleted file mode 100644
index e5517854c34d..000000000000
--- a/pkgs/development/tools/haskell/ghc-gc-tune/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath }:
-
-cabal.mkDerivation (self: {
-  pname = "ghc-gc-tune";
-  version = "0.3";
-  sha256 = "0ghp3f86m91zi6kl8zq157717s2p73nwdgln4aiclq830m72ys9w";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ filepath ];
-  meta = {
-    homepage = "http://code.haskell.org/~dons/code/ghc-gc-tune";
-    description = "Graph performance of Haskell programs with different GC flags";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/ghcid/default.nix b/pkgs/development/tools/haskell/ghcid/default.nix
deleted file mode 100644
index 2ce069f53c37..000000000000
--- a/pkgs/development/tools/haskell/ghcid/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cmdargs, extra, filepath, tasty, tastyHunit, terminalSize
-, time
-}:
-
-cabal.mkDerivation (self: {
-  pname = "ghcid";
-  version = "0.3.2";
-  sha256 = "1kx20la4snldhd709y69za8bs57v90nblghfrxrvmzhrmpvh4bn3";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ cmdargs extra filepath terminalSize time ];
-  testDepends = [
-    cmdargs extra filepath tasty tastyHunit terminalSize time
-  ];
-  doCheck = false;
-  meta = {
-    homepage = "https://github.com/ndmitchell/ghcid#readme";
-    description = "GHCi based bare bones IDE";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/graphmod/default.nix b/pkgs/development/tools/haskell/graphmod/default.nix
deleted file mode 100644
index 496e854fb864..000000000000
--- a/pkgs/development/tools/haskell/graphmod/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, dotgen, filepath, haskellLexer }:
-
-cabal.mkDerivation (self: {
-  pname = "graphmod";
-  version = "1.2.6";
-  sha256 = "02p1x44ywv2mb4l2dsz9z3ybnvv4nns3882lqm3nc8sw2hkib8z3";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ dotgen filepath haskellLexer ];
-  meta = {
-    homepage = "http://github.com/yav/graphmod/wiki";
-    description = "Present the module dependencies of a program as a \"dot\" graph";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/happy-meta/default.nix b/pkgs/development/tools/haskell/happy-meta/default.nix
deleted file mode 100644
index 8241bf121033..000000000000
--- a/pkgs/development/tools/haskell/happy-meta/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, happy, haskellSrcMeta, mtl }:
-
-cabal.mkDerivation (self: {
-  pname = "happy-meta";
-  version = "0.2.0.7";
-  sha256 = "12599233lh0ffmvlim0gs5jzg8lly1g11i1cg44lb37bz3l7psh9";
-  buildDepends = [ haskellSrcMeta mtl ];
-  buildTools = [ happy ];
-  meta = {
-    description = "Quasi-quoter for Happy parsers";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/haskdogs/default.nix b/pkgs/development/tools/haskell/haskdogs/default.nix
deleted file mode 100644
index 27e4876ea093..000000000000
--- a/pkgs/development/tools/haskell/haskdogs/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, filepath, HSH }:
-
-cabal.mkDerivation (self: {
-  pname = "haskdogs";
-  version = "0.3.2";
-  sha256 = "0vl3c66ki9j9ncs2rapdn80kbfk0l3y97qwfraqlnjycdl10sm6r";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ Cabal filepath HSH ];
-  meta = {
-    homepage = "http://github.com/ierton/haskdogs";
-    description = "Generate ctags file for haskell project directory and it's deps";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/haskell-docs/default.nix b/pkgs/development/tools/haskell/haskell-docs/default.nix
deleted file mode 100644
index 9cc92aafc219..000000000000
--- a/pkgs/development/tools/haskell/haskell-docs/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, aeson, Cabal, filepath, ghcPaths, haddock, monadLoops
-, text, unorderedContainers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "haskell-docs";
-  version = "4.2.2";
-  sha256 = "0w52kzwjzd5jl8v55rjy5550cy2fcyj9j5b7b33vbwjyh06gfrk1";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    aeson Cabal filepath ghcPaths haddock monadLoops text
-    unorderedContainers
-  ];
-  doCheck = false;
-  meta = {
-    homepage = "http://github.com/chrisdone/haskell-docs";
-    description = "A program to find and display the docs and type of a name";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hasktags/default.nix b/pkgs/development/tools/haskell/hasktags/default.nix
deleted file mode 100644
index 03dfaee87861..000000000000
--- a/pkgs/development/tools/haskell/hasktags/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath, json, utf8String }:
-
-cabal.mkDerivation (self: {
-  pname = "hasktags";
-  version = "0.69.0";
-  sha256 = "1bba6w5h5a5frc899cdlxcyshiqdni6lcqby618akr1917ih1qh8";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ filepath json utf8String ];
-  jailbreak = true;
-  meta = {
-    homepage = "http://github.com/MarcWeber/hasktags";
-    description = "Produces ctags \"tags\" and etags \"TAGS\" files for Haskell programs";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hdevtools/default.nix b/pkgs/development/tools/haskell/hdevtools/default.nix
deleted file mode 100644
index 8f1397775b7e..000000000000
--- a/pkgs/development/tools/haskell/hdevtools/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ cabal, cmdargs, ghcPaths, network, syb, time, fetchurl }:
-
-cabal.mkDerivation (self: {
-  pname = "hdevtools";
-  version = "0.1.0.6-pre-github-schell-9e34f7dd";
-  sha256 = "1a218m817q35f52fv6mn28sfv136i6fm2mzgdidpm24pc0585gl7";
-  isLibrary = false;
-  isExecutable = true;
-  patches = [ (fetchurl { url = "https://github.com/ts468/hdevtools/pull/2.patch"; sha256 = "104vdw6qxl71fdg43ppv0hrg6k17zaijq73vap794178d3gb35al"; }) ];
-  buildDepends = [ cmdargs ghcPaths network syb time ];
-  meta = {
-    homepage = "https://github.com/bitc/hdevtools/";
-    description = "Persistent GHC powered background server for FAST haskell development tools";
-    license = self.stdenv.lib.licenses.mit;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hlint/default.nix b/pkgs/development/tools/haskell/hlint/default.nix
deleted file mode 100644
index 17813ac1a33a..000000000000
--- a/pkgs/development/tools/haskell/hlint/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, ansiTerminal, cmdargs, cpphs, extra, filepath
-, haskellSrcExts, hscolour, transformers, uniplate
-}:
-
-cabal.mkDerivation (self: {
-  pname = "hlint";
-  version = "1.9.13";
-  sha256 = "1cj487l3jvrp43acwk3ihc5mzyqwxxa0nqahad27sd3bbmx86p4a";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    ansiTerminal cmdargs cpphs extra filepath haskellSrcExts hscolour
-    transformers uniplate
-  ];
-  meta = {
-    homepage = "http://community.haskell.org/~ndm/hlint/";
-    description = "Source code suggestions";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hobbes/default.nix b/pkgs/development/tools/haskell/hobbes/default.nix
deleted file mode 100644
index a9b48f922c86..000000000000
--- a/pkgs/development/tools/haskell/hobbes/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filemanip, filepath, fsnotify, systemFilepath, text }:
-
-cabal.mkDerivation (self: {
-  pname = "hobbes";
-  version = "0.2.2";
-  sha256 = "1pri63d59q918jv1hdp2ib06m6lzw9a2b6bjyn86b2qrrx2512xd";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ filemanip filepath fsnotify systemFilepath text ];
-  meta = {
-    homepage = "http://github.com/jhickner/hobbes";
-    description = "A small file watcher for OSX";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hp2any-manager/default.nix b/pkgs/development/tools/haskell/hp2any-manager/default.nix
deleted file mode 100644
index 537550e989fb..000000000000
--- a/pkgs/development/tools/haskell/hp2any-manager/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cairo, filepath, glade, glib, gtk, gtkglext, hp2anyCore
-, hp2anyGraph, OpenGL, time
-}:
-
-cabal.mkDerivation (self: {
-  pname = "hp2any-manager";
-  version = "0.4.6";
-  sha256 = "143j3ylvzyq1s2l357vzqrwdcgg6rqhnmv0awb3nvm66c9smaarv";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    cairo filepath glade glib gtk gtkglext hp2anyCore hp2anyGraph
-    OpenGL time
-  ];
-  meta = {
-    homepage = "http://www.haskell.org/haskellwiki/Hp2any";
-    description = "A utility to visualise and compare heap profiles";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hsb2hs/default.nix b/pkgs/development/tools/haskell/hsb2hs/default.nix
deleted file mode 100644
index 9efebdf1db76..000000000000
--- a/pkgs/development/tools/haskell/hsb2hs/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath, preprocessorTools }:
-
-cabal.mkDerivation (self: {
-  pname = "hsb2hs";
-  version = "0.2";
-  sha256 = "013n3l80449wxmbfmcidg8mdjk4nkxv7s3jcbfy5g4jps6gsg1fx";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ filepath preprocessorTools ];
-  meta = {
-    description = "Preprocesses a file, adding blobs from files as string literals";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hscolour/default.nix b/pkgs/development/tools/haskell/hscolour/default.nix
deleted file mode 100644
index bb00ade3d4c2..000000000000
--- a/pkgs/development/tools/haskell/hscolour/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal }:
-
-cabal.mkDerivation (self: {
-  pname = "hscolour";
-  version = "1.20.3";
-  sha256 = "15ix93sw4p7g5ln2halcgqppdc0i0vmkzcjzxvqzkk9yp9pq3nrs";
-  isLibrary = true;
-  isExecutable = true;
-  meta = {
-    homepage = "http://code.haskell.org/~malcolm/hscolour/";
-    description = "Colourise Haskell code";
-    license = "GPL";
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hscope/default.nix b/pkgs/development/tools/haskell/hscope/default.nix
deleted file mode 100644
index a295cc4896ca..000000000000
--- a/pkgs/development/tools/haskell/hscope/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cereal, cpphs, deepseq, haskellSrcExts, mtl, pureCdb
-, testSimple, uniplate, Unixutils, vector
-}:
-
-cabal.mkDerivation (self: {
-  pname = "hscope";
-  version = "0.4.1";
-  sha256 = "1m5mp45pvf64pnpc3lsig382177vfc232bbm9g3a8q58jrwridy7";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    cereal cpphs deepseq haskellSrcExts mtl pureCdb uniplate vector
-  ];
-  testDepends = [ mtl testSimple Unixutils ];
-  meta = {
-    homepage = "https://github.com/bosu/hscope";
-    description = "cscope like browser for Haskell code";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hslogger/default.nix b/pkgs/development/tools/haskell/hslogger/default.nix
deleted file mode 100644
index 40ce0f342331..000000000000
--- a/pkgs/development/tools/haskell/hslogger/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, mtl, network, time }:
-
-cabal.mkDerivation (self: {
-  pname = "hslogger";
-  version = "1.2.6";
-  sha256 = "0yqw7824bn8vb9iynx8lkgswxd0nz484k4bvcwd02wvakbbfawkk";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ mtl network time ];
-  meta = {
-    homepage = "http://software.complete.org/hslogger";
-    description = "Versatile logging framework";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/ihaskell/default.nix b/pkgs/development/tools/haskell/ihaskell/default.nix
deleted file mode 100644
index 53956a3e098a..000000000000
--- a/pkgs/development/tools/haskell/ihaskell/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, aeson, base64Bytestring, cereal, classyPrelude, cmdargs
-, filepath, ghcParser, ghcPaths, haskeline, haskellSrcExts, here
-, hlint, hspec, HTTP, HUnit, MissingH, monoTraversable, mtl, parsec
-, random, setenv, shelly, split, stm, strict, systemArgv0
-, systemFilepath, tar, text, transformers, unorderedContainers
-, utf8String, uuid, vector, zeromq4Haskell
-}:
-
-cabal.mkDerivation (self: {
-  pname = "ihaskell";
-  version = "0.4.3.0";
-  sha256 = "1k6i56cdzv5ikci20brq7qj07nqdpzkfj7xr69lh1gvx7xb24ida";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    aeson base64Bytestring cereal classyPrelude cmdargs filepath
-    ghcParser ghcPaths haskeline haskellSrcExts here hlint hspec HTTP
-    HUnit MissingH monoTraversable mtl parsec random shelly split stm
-    strict systemArgv0 systemFilepath tar text transformers
-    unorderedContainers utf8String uuid vector zeromq4Haskell
-  ];
-  testDepends = [
-    aeson base64Bytestring cereal classyPrelude cmdargs filepath
-    ghcParser ghcPaths haskeline haskellSrcExts here hlint hspec HTTP
-    HUnit MissingH monoTraversable mtl parsec random setenv shelly
-    split stm strict systemArgv0 systemFilepath tar text transformers
-    unorderedContainers utf8String uuid vector zeromq4Haskell
-  ];
-  jailbreak = true;
-  doCheck = false;
-  meta = {
-    homepage = "http://gibiansky.github.io/IHaskell/";
-    description = "A Haskell backend kernel for the IPython project";
-    license = self.stdenv.lib.licenses.mit;
-    platforms = self.ghc.meta.platforms;
-    maintainers = with self.stdenv.lib.maintainers; [ edwtjo ];
-  };
-})
diff --git a/pkgs/development/tools/haskell/jailbreak-cabal/default.nix b/pkgs/development/tools/haskell/jailbreak-cabal/default.nix
deleted file mode 100644
index a6986c1cdc54..000000000000
--- a/pkgs/development/tools/haskell/jailbreak-cabal/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal }:
-
-cabal.mkDerivation (self: {
-  pname = "jailbreak-cabal";
-  version = "1.1";
-  sha256 = "0x0dkzfjsgqpjmldgami46ki9k7pgy7ll4slms0kdc89qryzp7dg";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ Cabal ];
-  meta = {
-    homepage = "http://github.com/peti/jailbreak-cabal";
-    description = "Strip version restrictions from build dependencies in Cabal files";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/keter/default.nix b/pkgs/development/tools/haskell/keter/default.nix
deleted file mode 100644
index 9aa35ea940ff..000000000000
--- a/pkgs/development/tools/haskell/keter/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, aeson, async, attoparsec, blazeBuilder, caseInsensitive
-, conduit, conduitExtra, dataDefault, filepath, fsnotify, hspec
-, httpClient, httpConduit, httpReverseProxy, httpTypes, liftedBase
-, mtl, network, networkConduitTls, random, regexTdfa, stm
-, systemFileio, systemFilepath, tar, text, time, transformers
-, unixCompat, unorderedContainers, vector, wai, waiAppStatic
-, waiExtra, warp, warpTls, yaml, zlib
-}:
-
-cabal.mkDerivation (self: {
-  pname = "keter";
-  version = "1.3.6";
-  sha256 = "00g34gazj3kk39nk34vzw88dy04rr3swb0hcl6k6gafwqrpv3i79";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    aeson async attoparsec blazeBuilder caseInsensitive conduit
-    conduitExtra dataDefault filepath fsnotify httpClient httpConduit
-    httpReverseProxy httpTypes liftedBase mtl network networkConduitTls
-    random regexTdfa stm systemFileio systemFilepath tar text time
-    transformers unixCompat unorderedContainers vector wai waiAppStatic
-    waiExtra warp warpTls yaml zlib
-  ];
-  testDepends = [ conduit hspec transformers ];
-  meta = {
-    homepage = "http://www.yesodweb.com/";
-    description = "Web application deployment manager, focusing on Haskell web frameworks";
-    license = self.stdenv.lib.licenses.mit;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/liquid-fixpoint/default.nix b/pkgs/development/tools/haskell/liquid-fixpoint/default.nix
deleted file mode 100644
index 60a653ef36b5..000000000000
--- a/pkgs/development/tools/haskell/liquid-fixpoint/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, ansiTerminal, attoparsec, bifunctors, cmdargs, deepseq
-, filemanip, filepath, hashable, intern, mtl, ocaml, parsec, syb
-, text, textFormat, transformers, unorderedContainers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "liquid-fixpoint";
-  version = "0.2.1.0";
-  sha256 = "11l9750ldxcb5jq34dl0iggpi9dh1zwjnlzgmwg4qvsgcq8cakdf";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    ansiTerminal attoparsec bifunctors cmdargs deepseq filemanip
-    filepath hashable intern mtl parsec syb text textFormat
-    transformers unorderedContainers
-  ];
-  buildTools = [ ocaml ];
-  meta = {
-    homepage = "https://github.com/ucsd-progsys/liquid-fixpoint";
-    description = "Predicate Abstraction-based Horn-Clause/Implication Constraint Solver";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/liquidhaskell/default.nix b/pkgs/development/tools/haskell/liquidhaskell/default.nix
deleted file mode 100644
index 0fd9408324c0..000000000000
--- a/pkgs/development/tools/haskell/liquidhaskell/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, aeson, ansiTerminal, bifunctors, cmdargs, cpphs
-, dataDefault, deepseq, Diff, filemanip, filepath, fingertree
-, ghcPaths, hashable, hscolour, intern, liquidFixpoint, mtl
-, optparseApplicative, parsec, syb, tagged, tasty, tastyHunit
-, tastyRerun, text, time, unorderedContainers, vector
-}:
-
-cabal.mkDerivation (self: {
-  pname = "liquidhaskell";
-  version = "0.2.1.0";
-  sha256 = "172ki1pr096jc1azs6hq1p6czjr2gxb0zafmlg9bicn4nwp2h7vy";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    aeson ansiTerminal bifunctors cmdargs cpphs dataDefault deepseq
-    Diff filemanip filepath fingertree ghcPaths hashable hscolour
-    intern liquidFixpoint mtl parsec syb text time unorderedContainers
-    vector
-  ];
-  testDepends = [
-    filepath optparseApplicative tagged tasty tastyHunit tastyRerun
-  ];
-  doCheck = false;
-  meta = {
-    homepage = "http://goto.ucsd.edu/liquidhaskell";
-    description = "Liquid Types for Haskell";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/packdeps/default.nix b/pkgs/development/tools/haskell/packdeps/default.nix
deleted file mode 100644
index 292f6af944fc..000000000000
--- a/pkgs/development/tools/haskell/packdeps/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, filepath, split, tar, text, time }:
-
-cabal.mkDerivation (self: {
-  pname = "packdeps";
-  version = "0.4.0.3";
-  sha256 = "08an9nwg448d3w4yds67l02mgikmjmn52pvva3i386fv4hfkabhp";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ Cabal filepath split tar text time ];
-  meta = {
-    homepage = "http://packdeps.haskellers.com/";
-    description = "Check your cabal packages for lagging dependencies";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    maintainers = with self.stdenv.lib.maintainers; [ bergey ];
-  };
-})
diff --git a/pkgs/development/tools/haskell/packunused/default.nix b/pkgs/development/tools/haskell/packunused/default.nix
deleted file mode 100644
index 9df5b2472bf8..000000000000
--- a/pkgs/development/tools/haskell/packunused/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, filepath, haskellSrcExts, optparseApplicative
-, split
-}:
-
-cabal.mkDerivation (self: {
-  pname = "packunused";
-  version = "0.1.1.3";
-  sha256 = "1f8lc9lzqwyzdz1j8czdan04d4bj393xk1rxfhr39j4a56qskp1c";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    Cabal filepath haskellSrcExts optparseApplicative split
-  ];
-  jailbreak = true;
-  meta = {
-    homepage = "https://github.com/hvr/packunused";
-    description = "Tool for detecting redundant Cabal package dependencies";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/pointfree/default.nix b/pkgs/development/tools/haskell/pointfree/default.nix
deleted file mode 100644
index 4eb911ebd621..000000000000
--- a/pkgs/development/tools/haskell/pointfree/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, haskellSrcExts, HUnit, QuickCheck, transformers }:
-
-cabal.mkDerivation (self: {
-  pname = "pointfree";
-  version = "1.0.4.8";
-  sha256 = "0nb3mqp6zwnnq6fs27xhcqv4w8h6sr5k01hldkqnkgwz0yyy7ljy";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ haskellSrcExts transformers ];
-  testDepends = [ haskellSrcExts HUnit QuickCheck transformers ];
-  jailbreak = true;
-  meta = {
-    description = "Tool for refactoring expressions into pointfree form";
-    license = "unknown";
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/pointful/default.nix b/pkgs/development/tools/haskell/pointful/default.nix
deleted file mode 100644
index 7f077d160a3c..000000000000
--- a/pkgs/development/tools/haskell/pointful/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, haskellSrc, mtl, syb }:
-
-cabal.mkDerivation (self: {
-  pname = "pointful";
-  version = "1.0.2";
-  sha256 = "00xlxgdajkbi5d6gv88wdpwm16xdryshszz5qklryi0p65mmp99p";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ haskellSrc mtl syb ];
-  meta = {
-    homepage = "http://github.com/23Skidoo/pointful";
-    description = "Pointful refactoring tool";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/profiteur/default.nix b/pkgs/development/tools/haskell/profiteur/default.nix
deleted file mode 100644
index b637e563ffb2..000000000000
--- a/pkgs/development/tools/haskell/profiteur/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, aeson, attoparsec, filepath, text, unorderedContainers
-, vector
-}:
-
-cabal.mkDerivation (self: {
-  pname = "profiteur";
-  version = "0.1.2.1";
-  sha256 = "1108hhh2ivhs85jkga4wps2yscgjnp211sw5w45j4wp9dgpz2hak";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    aeson attoparsec filepath text unorderedContainers vector
-  ];
-  meta = {
-    homepage = "http://github.com/jaspervdj/profiteur";
-    description = "Treemap visualiser for GHC prof files";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-    hydraPlatforms = self.stdenv.lib.platforms.none;
-    broken = true;
-  };
-})
diff --git a/pkgs/development/tools/haskell/rehoo/default.nix b/pkgs/development/tools/haskell/rehoo/default.nix
deleted file mode 100644
index f7993feddf88..000000000000
--- a/pkgs/development/tools/haskell/rehoo/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cmdargs, parallelIo, shelly, split, systemFilepath, text
-}:
-
-cabal.mkDerivation (self: {
-  pname = "rehoo";
-  version = "0.3.1";
-  sha256 = "0pwmz1q2866yj8hxbvha4v1smhppkd3jsrrhbhmbxw137l54ijgf";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    cmdargs parallelIo shelly split systemFilepath text
-  ];
-  meta = {
-    homepage = "https://github.com/jwiegley/rehoo";
-    description = "Rebuild default.hoo from many .hoo files in the current directory";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/splot/default.nix b/pkgs/development/tools/haskell/splot/default.nix
deleted file mode 100644
index 0e984778579d..000000000000
--- a/pkgs/development/tools/haskell/splot/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, bytestringLexing, cairo, colour, HUnit, mtl, strptime
-, time, vcsRevision
-}:
-
-cabal.mkDerivation (self: {
-  pname = "splot";
-  version = "0.3.12";
-  sha256 = "0xk5p2ikrzrmhvl69cl36sskcqgfnhxbbdlyp7bzl5pny0l0h9in";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    bytestringLexing cairo colour HUnit mtl strptime time vcsRevision
-  ];
-  meta = {
-    homepage = "http://www.haskell.org/haskellwiki/Splot";
-    description = "A tool for visualizing the lifecycle of many concurrent multi-staged processes";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/threadscope/default.nix b/pkgs/development/tools/haskell/threadscope/default.nix
deleted file mode 100644
index f31ef0d52fa8..000000000000
--- a/pkgs/development/tools/haskell/threadscope/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, binary, cairo, deepseq, filepath, ghcEvents, glib, gtk
-, mtl, pango, text, time
-}:
-
-cabal.mkDerivation (self: {
-  pname = "threadscope";
-  version = "0.2.6";
-  sha256 = "0pycxvf3gjx86yp948anczxidhi6ra95szkqyvvlfpriay7klfya";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    binary cairo deepseq filepath ghcEvents glib gtk mtl pango text
-    time
-  ];
-  configureFlags = "--ghc-options=-rtsopts";
-  meta = {
-    homepage = "http://www.haskell.org/haskellwiki/ThreadScope";
-    description = "A graphical tool for profiling parallel Haskell programs";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/timeplot/default.nix b/pkgs/development/tools/haskell/timeplot/default.nix
deleted file mode 100644
index bcc7b7c35d69..000000000000
--- a/pkgs/development/tools/haskell/timeplot/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, bytestringLexing, cairo, Chart, ChartCairo, colour
-, dataDefault, lens, regexTdfa, strptime, time, transformers
-, vcsRevision
-}:
-
-cabal.mkDerivation (self: {
-  pname = "timeplot";
-  version = "1.0.27";
-  sha256 = "072bxa0pfxyia4xvj0w0h8v3yfk05bbq5j905sj6jf9apjr9h558";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [
-    bytestringLexing cairo Chart ChartCairo colour dataDefault lens
-    regexTdfa strptime time transformers vcsRevision
-  ];
-  meta = {
-    homepage = "http://haskell.org/haskellwiki/Timeplot";
-    description = "A tool for visualizing time series from log files";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/una/default.nix b/pkgs/development/tools/haskell/una/default.nix
deleted file mode 100644
index 9b80f6d478a2..000000000000
--- a/pkgs/development/tools/haskell/una/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, cmdargs, filepath, ioStorage }:
-
-cabal.mkDerivation (self: {
-  pname = "una";
-  version = "2.1.0";
-  sha256 = "0gpycwd0dgnw7cdicpn19wv1xb4jq3j9dfzry2ilv85h02zkwfvh";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ cmdargs filepath ioStorage ];
-  meta = {
-    homepage = "https://github.com/jwiegley/una";
-    description = "Universal un-archiver utility";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/uuagc/bootstrap.nix b/pkgs/development/tools/haskell/uuagc/bootstrap.nix
deleted file mode 100644
index 5e954c526c41..000000000000
--- a/pkgs/development/tools/haskell/uuagc/bootstrap.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath, haskellSrcExts, mtl, uulib }:
-
-cabal.mkDerivation (self: {
-  pname = "uuagc-bootstrap";
-  version = "0.9.40.2";
-  sha256 = "0zsb8pz2zx7y8sjp392hpdk30dzzmppjizcnlgd1wvq2csacnfxq";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ filepath haskellSrcExts mtl uulib ];
-  meta = {
-    homepage = "http://www.cs.uu.nl/wiki/HUT/WebHome";
-    description = "Attribute Grammar System of Universiteit Utrecht";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/uuagc/cabal.nix b/pkgs/development/tools/haskell/uuagc/cabal.nix
deleted file mode 100644
index ab85b50688b4..000000000000
--- a/pkgs/development/tools/haskell/uuagc/cabal.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, Cabal, filepath, mtl, uulib }:
-
-cabal.mkDerivation (self: {
-  pname = "uuagc-cabal";
-  version = "1.0.6.0";
-  sha256 = "02xqj4vz7hir0llxl8n517qv22jlmilknhqzx4l55gccffg7zj6w";
-  buildDepends = [ Cabal filepath mtl uulib ];
-  meta = {
-    homepage = "http://www.cs.uu.nl/wiki/HUT/WebHome";
-    description = "Cabal plugin for the Universiteit Utrecht Attribute Grammar System";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/uuagc/default.nix b/pkgs/development/tools/haskell/uuagc/default.nix
deleted file mode 100644
index 230174dccbc6..000000000000
--- a/pkgs/development/tools/haskell/uuagc/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-# This file was auto-generated by cabal2nix. Please do NOT edit manually!
-
-{ cabal, filepath, haskellSrcExts, mtl, uuagcCabal, uulib }:
-
-cabal.mkDerivation (self: {
-  pname = "uuagc";
-  version = "0.9.51";
-  sha256 = "07nymg525x41y8pl94d0n990h1yz5km8v0fasiggqv94sd04j22w";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [ filepath haskellSrcExts mtl uuagcCabal uulib ];
-  meta = {
-    homepage = "http://www.cs.uu.nl/wiki/HUT/WebHome";
-    description = "Attribute Grammar System of Universiteit Utrecht";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
