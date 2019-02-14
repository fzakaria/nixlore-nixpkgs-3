From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Adding option to enforce the config
Date: Thu, 14 Feb 2019 10:25:32 +0000
Message-ID: <55755.patch.ba6ec3d26fa9@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755/commits/ba6ec3d26fa91733bcefcb3a651786cd2d77d44e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 24 ++++++++++++++++++++++++
 pkgs/stdenv/generic/check-meta.nix   |  1 +
 2 files changed, 25 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 6c84445356ca..c19dbdc1919a 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -65,6 +65,27 @@ in
       '';
     };
 
+    boot.enforceRequiredConfig = mkOption {
+      type = types.listOf types.attrs;
+      default = [];
+      example = literalExample "[ pkgs.kernelPatches.ubuntu_fan_4_4 ]";
+      description = ''
+        '';
+    };
+
+    boot.kernelConfig = mkOption {
+      # for now use str but in the end should use kernelItem
+      type = types.attrsOf types.str;
+      default = {};
+      # example = literalExample "[ pkgs.kernelPatches.ubuntu_fan_4_4 ]";
+      description = ''
+        Declarative kernel configuration.
+        Also set by requiredKernelConfig when enforceRequiredConfig is set.
+        '';
+    };
+
+
+
     boot.kernelPatches = mkOption {
       type = types.listOf types.attrs;
       default = [];
@@ -298,6 +319,9 @@ in
       };
     };
 
+
+    boot.kernelConfig = mkIf config.boot.enforceRequiredConfig config.system.requiredKernelConfig;
+
     # The config options that all modules can depend upon
     system.requiredKernelConfig = with config.lib.kernelConfig; [
       # !!! Should this really be needed?
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index fe0c8cfad919..53f30d340b3d 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -185,6 +185,7 @@ let
 
     # Weirder stuff that doesn't appear in the documentation?
     knownVulnerabilities = listOf str;
+    requiredKernelConfig = listOf str;
     name = str;
     version = str;
     tag = str;
