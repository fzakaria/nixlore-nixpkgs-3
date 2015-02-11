From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell-ng: fix use of unsafeDiscardStringContext
Date: Wed, 11 Feb 2015 17:53:25 +0000
Message-ID: <6307.patch.78841e71366b@nixpkgs.nixlore.dev>
In-Reply-To: <6307@nixpkgs.nixlore.dev>
References: <6307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6307/commits/78841e71366ba02b5e48a02a485259824feeb152
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix          | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 6f01e3632d21..75fe64a5c0cf 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -101,13 +101,15 @@ let
   haskellBuildInputsClosure = stdenv.lib.filter isHaskellPkg (stdenv.lib.closePropagation allBuildInputs);
   systemBuildInputs = stdenv.lib.filter isSystemPkg allBuildInputs;
 
-  pathExists = x: builtins.pathExists (builtins.unsafeDiscardStringContext x);
-  addEach = xs: p: map (x: p + x) xs;
-  subPaths = ps: xs: with stdenv.lib; filter pathExists (concatMap (addEach ps) xs);
-  extraIncludeDirs = subPaths ["/include"] systemLibraries;
-  extraLibDirs = subPaths ["/lib" "/lib64"] systemLibraries;
-  extraIncludeFlags = addEach extraIncludeDirs "--extra-include-dirs=";
-  extraLibFlags = addEach extraLibDirs "--extra-lib-dirs=";
+  # Note: cannot use builtins.pathExists here because that doesn't work for strings
+  # with contexts.
+  hasSubPath = path: sub: builtins.readDir path ? ${sub};
+  subPaths = subs: with stdenv.lib;
+    concatMap (path: map (sub: path + "/" + sub) (filter (hasSubPath path) subs));
+  extraIncludeDirs = subPaths ["include"] systemLibraries;
+  extraLibDirs = subPaths ["lib" "lib64"] systemLibraries;
+  extraIncludeFlags = map (x: "--extra-include-dirs=" + x) extraIncludeDirs;
+  extraLibFlags = map (x: "--extra-lib-dirs=" + x) extraLibDirs;
 
 in
 stdenv.mkDerivation ({
