From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add haskell-ListZipper-1.2.0.2
Date: Wed, 24 Oct 2012 11:26:26 +0000
Message-ID: <173.patch.86eddda7122a@nixpkgs.nixlore.dev>
In-Reply-To: <173@nixpkgs.nixlore.dev>
References: <173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173/commits/86eddda7122a32c439319d79ce9121c3d92220aa
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/ListZipper/default.nix        | 13 +++++++++++++
 pkgs/top-level/haskell-packages.nix                 |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/ListZipper/default.nix

diff --git a/pkgs/development/libraries/haskell/ListZipper/default.nix b/pkgs/development/libraries/haskell/ListZipper/default.nix
new file mode 100644
index 000000000000..d7307bde5d71
--- /dev/null
+++ b/pkgs/development/libraries/haskell/ListZipper/default.nix
@@ -0,0 +1,13 @@
+{ cabal, QuickCheck }:
+
+cabal.mkDerivation (self: {
+  pname = "ListZipper";
+  version = "1.2.0.2";
+  sha256 = "0z3izxpl21fxz43jpx7zqs965anb3gp5vidv3pwwznr88ss2j6a9";
+  buildDepends = [ QuickCheck ];
+  meta = {
+    description = "Simple zipper for lists";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 4acc9ab0186b..8c31420a2726 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1097,6 +1097,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   ListLike = callPackage ../development/libraries/haskell/ListLike {};
 
+  ListZipper = callPackage ../development/libraries/haskell/ListZipper {};
+
   lrucache = callPackage ../development/libraries/haskell/lrucache {};
 
   ltk = callPackage ../development/libraries/haskell/ltk {};
