From: "Eric Wolf" <ericwolf42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-opencv: fix build and #47595
Date: Sat, 10 Nov 2018 16:42:59 +0000
Message-ID: <50192.patch.8b8c9baf2999@nixpkgs.nixlore.dev>
In-Reply-To: <50192@nixpkgs.nixlore.dev>
References: <50192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50192/commits/8b8c9baf299972a7b16f621a3ce1cf7477a6e030
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

applied patch can be removed, when
https://github.com/LumiGuide/haskell-opencv/commit/cd613e200aa20887ded83256cf67d6903c207a60
hits hackage and later nixpkgs.
---
 .../haskell-modules/configuration-common.nix          |  4 ++++
 .../haskell-modules/patches/opencv-fix-116.patch      | 11 +++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/opencv-fix-116.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5928f6624e9b..f75368e403b9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -251,6 +251,10 @@ self: super: {
   # Fails for non-obvious reasons while attempting to use doctest.
   search = dontCheck super.search;
 
+  # see https://github.com/LumiGuide/haskell-opencv/commit/cd613e200aa20887ded83256cf67d6903c207a60
+  opencv = dontCheck (removeConfigureFlag (removeConfigureFlag (appendPatch super.opencv ./patches/opencv-fix-116.patch) "--with-gcc=${pkgs.stdenv.cc}/bin/c++") "--with-ld=${pkgs.stdenv.cc}/bin/c++");
+  opencv-extra = dontCheck (removeConfigureFlag (removeConfigureFlag (appendPatch super.opencv-extra ./patches/opencv-fix-116.patch) "--with-gcc=${pkgs.stdenv.cc}/bin/c++") "--with-ld=${pkgs.stdenv.cc}/bin/c++");
+
   # https://github.com/ekmett/structures/issues/3
   structures = dontCheck super.structures;
 
diff --git a/pkgs/development/haskell-modules/patches/opencv-fix-116.patch b/pkgs/development/haskell-modules/patches/opencv-fix-116.patch
new file mode 100644
index 000000000000..bf89d8daf9fc
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/opencv-fix-116.patch
@@ -0,0 +1,11 @@
+diff -ur opencv-0.0.2.1.bak/Setup.hs opencv-0.0.2.1/Setup.hs
+--- opencv-0.0.2.1.bak/Setup.hs	2018-11-10 17:18:41.355731189 +0100
++++ opencv-0.0.2.1/Setup.hs	2018-11-10 17:18:56.901681162 +0100
+@@ -3,6 +3,6 @@
+ 
+ main = do
+     args <- getArgs
+-    let args' | "configure" `elem` args = args ++ ["--with-gcc","c++", "--with-ld","c++"]
++    let args' | "configure" `elem` args = args ++ ["--with-gcc","c++"]
+               | otherwise               = args
+     defaultMainArgs args'
