From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boot: check only for manual configs
Date: Wed, 18 Sep 2019 08:45:06 +0000
Message-ID: <69013.patch.e155c73ad876@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013/commits/e155c73ad8766ad4dc7029c4247b7dcfc797cec7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only do the full check when the kernel is built with no features (aka
when built with linuxManualConfig).
---
 nixos/modules/system/boot/kernel.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 0574b961141d..afc4233d5801 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -319,11 +319,13 @@ in
       (isYes "BINFMT_ELF")
     ] ++ (optional (randstructSeed != "") (isYes "GCC_PLUGIN_RANDSTRUCT"));
 
-    assertions = let
+    # nixpkgs kernels are assumed to have all required features
+    assertions = if config.boot.kernelPackages.kernel ? features then [] else
+      let
         structuredCfg = lib.kernel.loadConfig config.boot.kernelPackages.kernel.configfile;
 
         # temporary duplicate of os-specific/linux/kernel/manual-config.nix
-        # it will be removed in favor of lib.kernel functions
+        # they will be consolidated in lib/kernel.nix
         cfg = let attrName = attr: attr; in {
           isSet = attr: hasAttr (attrName attr) cfg;
 
