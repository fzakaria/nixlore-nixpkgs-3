From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] idris: fix build with GHC 7.8.x
Date: Sat, 17 Jan 2015 11:01:40 +0000
Message-ID: <5812.patch.51b9c9b262a8@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/51b9c9b262a85e2658303d8706f56fa16fab04db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghc-7.8.x.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
index 991be3554e06..63e49196580f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.8.x.nix
@@ -36,6 +36,18 @@ self: super: {
 
   # mtl 2.2.x needs the latest transformers.
   mtl_2_2_1 = super.mtl_2_2_1.override { transformers = self.transformers_0_4_2_0; };
+
+  # Idris requires mtl 2.2.x.
+  idris = overrideCabal (super.idris.overrideScope (self: super: {
+    mkDerivation = drv: super.mkDerivation (drv // { doCheck = false; });
+    transformers = super.transformers_0_4_2_0;
+    transformers-compat = disableCabalFlag super.transformers-compat "three";
+    mtl = super.mtl_2_2_1;
+  })) (drv: {
+    jailbreak = true;           # idris is scared of lens 4.7
+    patchPhase = "find . -name '*.hs' -exec sed -i -s 's|-Werror||' {} +";
+  });                           # warning: "Module ‘Control.Monad.Error’ is deprecated"
+
 }
 
 // # packages relating to amazonka
