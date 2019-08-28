From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] haskell: get cabal-install-3.0.0.0 building on ghc-8.6.5
Date: Wed, 28 Aug 2019 13:17:09 +0000
Message-ID: <67624.patch.a2ebc5918c7d@nixpkgs.nixlore.dev>
In-Reply-To: <67624@nixpkgs.nixlore.dev>
References: <67624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624/commits/a2ebc5918c7d402c5638762b727491dd96cb3c48
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix  | 7 +++++--
 .../haskell-modules/configuration-ghc-8.6.x.nix            | 5 +++++
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 87ac0217fb25..2ed3ea44221c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -32,8 +32,11 @@ self: super: {
   # compiled on Linux. We provide the name to avoid evaluation errors.
   unbuildable = throw "package depends on meta package 'unbuildable'";
 
-  # Use the latest version of the Cabal library.
-  cabal-install = super.cabal-install.overrideScope (self: super: { Cabal = self.Cabal_2_4_1_0; });
+  cabal-install =
+    super.cabal-install.overrideScope (self: super: {
+      # Use the latest version of the Cabal library.
+      Cabal = self.Cabal_3_0_0_0;
+    });
 
   # The test suite depends on old versions of tasty and QuickCheck.
   hackage-security = dontCheck super.hackage-security;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
index 8d0582a8d067..2f1728ea03a2 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix
@@ -41,6 +41,11 @@ self: super: {
   unix = null;
   xhtml = null;
 
+  cabal-install = super.cabal-install.override {
+    # resolv-0.1.1.3 requires base-4.13 (GHC-8.8.1).
+    resolv = self.resolv_0_1_1_2;
+  };
+
   # https://github.com/tibbe/unordered-containers/issues/214
   unordered-containers = dontCheck super.unordered-containers;
 
