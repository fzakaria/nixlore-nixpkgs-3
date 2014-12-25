From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/68] ghcjs: update revisions
Date: Thu, 25 Dec 2014 03:06:22 +0000
Message-ID: <5463.patch.83d58831bca2@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/83d58831bca254e48bb7e3b687f2db22cd10c945
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/ghcjs/default.nix | 12 ++++++------
 pkgs/development/tools/haskell/ghcjs/ghcjs.patch | 13 ++-----------
 2 files changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/tools/haskell/ghcjs/default.nix b/pkgs/development/tools/haskell/ghcjs/default.nix
index 47bb656bc305..6b8467521492 100644
--- a/pkgs/development/tools/haskell/ghcjs/default.nix
+++ b/pkgs/development/tools/haskell/ghcjs/default.nix
@@ -17,21 +17,21 @@ let
   libDir = "share/ghcjs/${pkgs.stdenv.system}-${version}-${ghc.ghc.version}/ghcjs";
   ghcjsBoot = fetchgit {
     url = git://github.com/ghcjs/ghcjs-boot.git;
-    rev = "28f328ae5acb7427483ee1aaca66a4ed2df38472";
-    sha256 = "107sqpadbjqxs3ym23qbp141ihra0a8ijaar94dbpa69g8b0xyyl"; # no .git
+    rev = "5c7a71472d5a797e895914d3b82cea447a058793";
+    sha256 = "0dp97bgbnlr3sd9yfnk27p6dfv46fi26sn6y6qv1wxs5i29kmjav";
   };
   shims = fetchgit {
     url = git://github.com/ghcjs/shims.git;
-    rev = "5e11d33cb74f8522efca0ace8365c0dc994b10f6";
-    sha256 = "13i78wd064v0nvvx6js5wqw6s01hhf1s7z03c4465xp64a817gk4";
+    rev = "7e15b992b538298c0da1de73e202d950a279cbfb";
+    sha256 = "0ck7qwizrjxh9mjfqcaw083sjlwhd1kvgvdcp3plzh7g2kd1lmzn";
   };
 in cabal.mkDerivation (self: rec {
   pname = "ghcjs";
   inherit version;
   src = fetchgit {
     url = git://github.com/ghcjs/ghcjs.git;
-    rev = "fa0cc146b2fbdac28136fdca621e95930e2fd035";
-    sha256 = "1mvs4x0x1cv11m32n5kjil3q1jxszj6capshvgz3a7mzdm5cdqp8";
+    rev = "312a040d579133b4e251ac375e5f94e506c1a981";
+    sha256 = "0c3bjaz2wwi8lxmxp9bajyhcs97aazgzfgm1fc8mggk94nr4fhrk";
   };
   isLibrary = true;
   isExecutable = true;
diff --git a/pkgs/development/tools/haskell/ghcjs/ghcjs.patch b/pkgs/development/tools/haskell/ghcjs/ghcjs.patch
index f5197e46d204..92f67fb72127 100644
--- a/pkgs/development/tools/haskell/ghcjs/ghcjs.patch
+++ b/pkgs/development/tools/haskell/ghcjs/ghcjs.patch
@@ -1,5 +1,5 @@
 diff --git a/src-bin/Boot.hs b/src-bin/Boot.hs
-index d2c1fb3..15bf815 100644
+index 988955b..a55f07b 100644
 --- a/src-bin/Boot.hs
 +++ b/src-bin/Boot.hs
 @@ -512,9 +512,7 @@ initPackageDB :: B ()
@@ -46,16 +46,7 @@ index d2c1fb3..15bf815 100644
        mapM_ patchPackage =<< allPackages
        preparePrimops
        buildGenPrim
-@@ -672,7 +663,7 @@ patchPackage pkg
- 	    p' <- absPath p
- 	    cd (fromText pkg')
-             when isWindows (git_ ["config", "core.filemode", "false"])
--	    git_ ["apply", "-3", toTextI p']
-+	    git_ ["apply", toTextI p']
-       in  sub $ cond applyPatch (msg info $ "no patch for package " <> pkgName <> " found") =<< test_f p
-   | otherwise = return ()
- 
-@@ -1082,7 +1073,9 @@ cabalInstallFlags parmakeGhcjs = do
+@@ -1086,7 +1077,9 @@ cabalInstallFlags parmakeGhcjs = do
             , "--builddir",      "dist"
             , "--with-compiler", ghcjs ^. pgmLocText
             , "--with-hc-pkg",   ghcjsPkg ^. pgmLocText
