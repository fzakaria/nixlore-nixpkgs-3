From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-ng: Fix purescript build expression for GHC 7.8.
Date: Fri, 10 Apr 2015 08:59:29 +0000
Message-ID: <7303.patch.0fb056f52157@nixpkgs.nixlore.dev>
In-Reply-To: <7303@nixpkgs.nixlore.dev>
References: <7303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7303/commits/0fb056f521579ae3135c0b9edfb91e1588bf09dc
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-7.8.x.nix        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
index e9bdec89bd02..c9d11ce90b33 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
@@ -73,6 +73,15 @@ self: super: {
   mtl-prelude = self.mtl-prelude_1_0_3;
   equivalence = super.equivalence_0_2_5;        # required by Agda
 
+  # purescript requires mtl 2.2.x.
+  purescript = overrideCabal (super.purescript.overrideScope (self: super: {
+    mkDerivation = drv: super.mkDerivation (drv // { doCheck = false; });
+    mtl = super.mtl_2_2_1;
+    transformers = super.transformers_0_4_3_0;
+    haskeline = self.haskeline_0_7_2_1;
+    transformers-compat = disableCabalFlag super.transformers-compat "three";
+  })) (drv: {});
+
   # The test suite pulls in mtl 2.2.x
   command-qq = dontCheck super.command-qq;
 
@@ -96,7 +105,6 @@ self: super: {
   highlighter2 = markBroken super.highlighter2;
   hypher = markBroken super.hypher;
   miniforth = markBroken super.miniforth;
-  purescript = markBroken super.purescript;
   xhb-atom-cache = markBroken super.xhb-atom-cache;
   xhb-ewmh = markBroken super.xhb-ewmh;
   yesod-purescript = markBroken super.yesod-purescript;
