From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] haskell-ng: fix transformers-compat for GHC 7.6.x
Date: Sat, 17 Jan 2015 11:00:14 +0000
Message-ID: <5812.patch.2f4dc089a95c@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/2f4dc089a95cbea8451007585d10c39c43e5553f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-ghc-7.6.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
index 2a919789cbb8..55d2395cdcb0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.6.x.nix
@@ -16,6 +16,7 @@ self: super: {
   directory = null;
   filepath = null;
   ghc-prim = null;
+  haskeline = self.haskeline_0_7_1_3;   # GHC's version is broken: https://github.com/NixOS/nixpkgs/issues/5616.
   haskell2010 = null;
   haskell98 = null;
   hoopl = null;
@@ -27,13 +28,14 @@ self: super: {
   process = null;
   rts = null;
   template-haskell = null;
+  terminfo = self.terminfo_0_4_0_0;     # GHC's version is broken: https://github.com/NixOS/nixpkgs/issues/5616.
   time = null;
   unix = null;
 
-  terminfo = self.terminfo_0_4_0_0;
-  haskeline = self.haskeline_0_7_1_3;
+  # transformers is not a core library for this compiler.
   transformers = self.transformers_0_4_2_0;
   mtl = self.mtl_2_2_1;
+  transformers-compat = disableCabalFlag super.transformers-compat "three";
 
   # https://github.com/haskell/cabal/issues/2322
   Cabal_1_22_0_0 = super.Cabal_1_22_0_0.override { binary = self.binary_0_7_2_3; };
