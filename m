From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] ghcide: unbreak
Date: Fri, 13 Dec 2019 18:00:50 +0000
Message-ID: <75610.patch.c23ea8a76efc@nixpkgs.nixlore.dev>
In-Reply-To: <75610@nixpkgs.nixlore.dev>
References: <75610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75610/commits/c23ea8a76efc9271cb9cefaf3cfd713aebfac956
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, update the hackage2nix configuration to not mark it broken
automatically.

Then make sure the packages it depends on---haskell-lsp-types,
haskell-lsp and lsp-test---are depending on appropriate versions of
one another, and then plumb those into ghcide itself.
---
 .../configuration-hackage2nix.yaml            |  1 -
 .../haskell-modules/configuration-nix.nix     | 19 ++++++++++++++++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index ddcd00233816..0645db14eb0b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5014,7 +5014,6 @@ broken-packages:
   - ghci-lib
   - ghci-ng
   - ghci-pretty
-  - ghcide
   - ghcjs-base-stub
   - ghcjs-dom-jsffi
   - ghcjs-fetch
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 472e4c66fc73..808ee643c1a5 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -459,10 +459,23 @@ self: super: builtins.intersectAttrs super {
   # depends on 'hie' executable
   lsp-test = dontCheck super.lsp-test;
 
-  # tests depend on executable
-  ghcide = overrideCabal super.ghcide (drv: {
+  # These need to be matched
+  haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override {
+    haskell-lsp-types = self.haskell-lsp-types_0_18_0_0;
+  };
+  lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override {
+    haskell-lsp = self.haskell-lsp_0_18_0_0;
+  };
+
+  # tests depend on executable, needs newer version
+  ghcide = (overrideCabal super.ghcide (drv: {
+    broken = false;
     preCheck = ''export PATH="$PWD/dist/build/ghcide:$PATH"'';
-  });
+  })).override {
+    haskell-lsp = self.haskell-lsp_0_18_0_0;
+    haskell-lsp-types = self.haskell-lsp-types_0_18_0_0;
+    lsp-test = self.lsp-test_0_8_2_0;
+  };
 
   # GLUT uses `dlopen` to link to freeglut, so we need to set the RUNPATH correctly for
   # it to find `libglut.so` from the nix store. We do this by patching GLUT.cabal to pkg-config
