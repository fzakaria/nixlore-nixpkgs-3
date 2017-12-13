From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] haskellPackages.hspec-{meta,discover}: resolve store reference cycles
Date: Wed, 13 Dec 2017 10:19:57 +0000
Message-ID: <32629.patch.5ebdc4e81c7d@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/5ebdc4e81c7d19dbcb522441920c3f14501d66d0
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 91bf32f8ac8b..ac73c5ecd655 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -541,6 +541,13 @@ self: super: builtins.intersectAttrs super {
     configureFlags = drv.configureFlags or [] ++ ["--libdir=/var/empty"];
    });
 
+  hspec-meta = overrideCabal super.hspec-meta (drv: {
+    enableSeparateDataOutput = true;
+  });
+  hspec-discover = overrideCabal super.hspec-discover (drv: {
+    enableSeparateDataOutput = true;
+  });
+
   # Override a number of packages with specific references to $out in their
   # derivations
   stack = overrideCabal super.stack (drv: {
@@ -570,4 +577,5 @@ self: super: builtins.intersectAttrs super {
   # Tests require a browser: https://github.com/ku-fpg/blank-canvas/issues/73
   blank-canvas = dontCheck super.blank-canvas;
   blank-canvas_0_6_2 = dontCheck super.blank-canvas_0_6_2;
+
 }
