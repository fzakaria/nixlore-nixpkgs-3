From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/68] Add a temporary workaround for https://github.com/NixOS/nixpkgs/issues/3540
Date: Thu, 25 Dec 2014 03:05:45 +0000
Message-ID: <5463.patch.6f2b53400d29@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/6f2b53400d293d0e3ac91d5aa6dcff8f0a5f2d34
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-defaults.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haskell-defaults.nix b/pkgs/top-level/haskell-defaults.nix
index e79f6d9e25ee..fa71db6ae584 100644
--- a/pkgs/top-level/haskell-defaults.nix
+++ b/pkgs/top-level/haskell-defaults.nix
@@ -25,14 +25,24 @@
     codex = super.codex.override { hackageDb = super.hackageDb.override { Cabal = self.Cabal_1_20_0_2; }; };
     MonadRandom = self.MonadRandom_0_1_13; # requires transformers >= 0.4.x
     mtl = self.mtl_2_1_2;
+  } // (if !pkgs.stdenv.isDarwin then {} else {
     # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/2689
-    cabal = if !pkgs.stdenv.isDarwin then super.cabal else super.cabal.override {
-      extension = self : super : {
+    cabal = super.cabal.override {
+      extension = self: super: {
         noHaddock = true;
         hyperlinkSource = false;
       };
     };
-  };
+
+    # Temporary workaround for https://github.com/NixOS/nixpkgs/issues/3540
+    systemFileio = super.systemFileio.override {
+      cabal = super.cabal.override {
+        extension = self: super: {
+          doCheck = false;
+        };
+      };
+    };
+  });
 
   ghc763Prefs = self : super : ghc783Prefs self super // {
     aeson = self.aeson_0_7_0_4;
