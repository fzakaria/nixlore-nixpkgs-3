From: "Timofei Kushnir" <timophey@ecotelecom.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] additional fixes #2
Date: Tue, 25 Oct 2016 12:55:46 +0000
Message-ID: <19855.patch.1f20f63518c1@nixpkgs.nixlore.dev>
In-Reply-To: <19855@nixpkgs.nixlore.dev>
References: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855/commits/1f20f63518c15ddc81a7af2cd7b324ca53d98c9c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/testing/minimal-kernel.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/testing/minimal-kernel.nix b/nixos/modules/testing/minimal-kernel.nix
index d83854b8472e..cd137d75bcf8 100644
--- a/nixos/modules/testing/minimal-kernel.nix
+++ b/nixos/modules/testing/minimal-kernel.nix
@@ -13,15 +13,15 @@ let
     allowImportFromDerivation = true;
   };
 
-  kernelOverrides = origAttrs: derivation (origKernel.drvAttrs // {
+  kernelOverrides = origAttrs: origKernel.drvAttrs // {
     configurePhase = ''
       runHook preConfigure
-      mkdir ../build
+      mkdir -p ../build
       make $makeFlags "''${makeFlagsArray[@]}" mrproper
       make $makeFlags "''${makeFlagsArray[@]}" KCONFIG_ALLCONFIG=${configfile} allnoconfig
       runHook postConfigure
     '';
-  });
+  };
 
    kernelPackages = pkgs.linuxPackagesFor origKernel;
 in {
