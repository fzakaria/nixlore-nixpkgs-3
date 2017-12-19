From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/38] haskell-pandoc: drop obsolete constraints
Date: Tue, 19 Dec 2017 16:29:21 +0000
Message-ID: <32854.patch.46351ad4b772@nixpkgs.nixlore.dev>
In-Reply-To: <32854@nixpkgs.nixlore.dev>
References: <32854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32854/commits/46351ad4b772ef1b89fce157afade47151333ad0
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 20 -------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c8cba69cf654..66abc59664c9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -498,26 +498,6 @@ self: super: {
   # https://github.com/junjihashimoto/test-sandbox-compose/issues/2
   test-sandbox-compose = dontCheck super.test-sandbox-compose;
 
-  # Relax overspecified constraints. Unfortunately, jailbreak won't work.
-  pandoc = overrideCabal super.pandoc (drv: {
-    preConfigure = "sed -i -e 's,time .* < 1.6,time >= 1.5,' -e 's,haddock-library >= 1.1 && < 1.3,haddock-library >= 1.1,' pandoc.cabal";
-  });
-
-  # pandoc 2 dependency resolution
-  hslua_0_9_3 = super.hslua_0_9_3.override { lua5_1 = pkgs.lua5_3; };
-  hslua-module-text = super.hslua-module-text.override { hslua = self.hslua_0_9_3; };
-  texmath_0_10 = super.texmath_0_10.override { pandoc-types = self.pandoc-types_1_17_3; };
-  pandoc_2_0_5 = super.pandoc_2_0_5.override {
-    doctemplates = self.doctemplates_0_2_1;
-    pandoc-types = self.pandoc-types_1_17_3;
-    skylighting = self.skylighting_0_4_4_1;
-    texmath = self.texmath_0_10;
-  };
-  pandoc-citeproc_0_12_1_1 = super.pandoc-citeproc_0_12_1_1.override {
-    pandoc = self.pandoc_2_0_5;
-    pandoc-types = self.pandoc-types_1_17_3;
-  };
-
   # https://github.com/tych0/xcffib/issues/37
   xcffib = dontCheck super.xcffib;
 
