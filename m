From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] boot: effective requiredKernelConfig
Date: Wed, 18 Sep 2019 08:45:05 +0000
Message-ID: <69013.patch.845f8f07cb26@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013/commits/845f8f07cb26a747f73cef8f1344f244a77f7d5f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the check was skipped when features is set which is true for almost all
configurations. And the check was not run against the real kernel
config but a structured config that may or may not be altered during
kernel building.
---
 nixos/modules/system/boot/kernel.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index c247f334c23d..0574b961141d 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -319,9 +319,27 @@ in
       (isYes "BINFMT_ELF")
     ] ++ (optional (randstructSeed != "") (isYes "GCC_PLUGIN_RANDSTRUCT"));
 
-    # nixpkgs kernels are assumed to have all required features
-    assertions = if config.boot.kernelPackages.kernel ? features then [] else
-      let cfg = config.boot.kernelPackages.kernel.config; in map (attrs:
+    assertions = let
+        structuredCfg = lib.kernel.loadConfig config.boot.kernelPackages.kernel.configfile;
+
+        # temporary duplicate of os-specific/linux/kernel/manual-config.nix
+        # it will be removed in favor of lib.kernel functions
+        cfg = let attrName = attr: attr; in {
+          isSet = attr: hasAttr (attrName attr) cfg;
+
+          getValue = attr: if cfg.isSet attr then getAttr (attrName attr) cfg else null;
+
+          isYes = attr: (cfg.getValue attr) == "y";
+
+          isNo = attr: (cfg.getValue attr) == "n";
+
+          isModule = attr: (cfg.getValue attr) == "m";
+
+          isEnabled = attr: (cfg.isModule attr) || (cfg.isYes attr);
+
+          isDisabled = attr: (!(cfg.isSet attr)) || (cfg.isNo attr);
+        } // structuredCfg;
+      in map (attrs:
         { assertion = attrs.assertion cfg; inherit (attrs) message; }
       ) config.system.requiredKernelConfig;
 
