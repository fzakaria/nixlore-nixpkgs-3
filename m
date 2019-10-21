From: "exfalso" <0slemi0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Address comments
Date: Mon, 21 Oct 2019 13:07:14 +0000
Message-ID: <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529/commits/75f0dea12e9010bfba51ca845e010a645a4cf20f
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/cpu/intel.nix          | 65 +++++++++++++++++--
 nixos/modules/hardware/intel-sgx.nix          | 25 -------
 nixos/modules/module-list.nix                 |  4 +-
 .../modules/services/hardware/intel-aesmd.nix | 43 ------------
 4 files changed, 61 insertions(+), 76 deletions(-)
 delete mode 100644 nixos/modules/hardware/intel-sgx.nix
 delete mode 100644 nixos/modules/services/hardware/intel-aesmd.nix

diff --git a/nixos/modules/hardware/cpu/intel.nix b/nixos/modules/hardware/cpu/intel.nix
index acce565fd808..04c6ad2ef7cc 100644
--- a/nixos/modules/hardware/cpu/intel.nix
+++ b/nixos/modules/hardware/cpu/intel.nix
@@ -2,7 +2,11 @@
 
 with lib;
 
-{
+let
+
+  intel = config.hardware.cpu.intel;
+
+in {
 
   ###### interface
 
@@ -16,14 +20,65 @@ with lib;
       '';
     };
 
+    hardware.cpu.intel.sgx = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable SGX.
+          This will allow SGX enclaves to be loaded, assuming SGX is enabled in the BIOS.
+          Note: loading this driver taints the kernel
+        '';
+      };
+    };
+
+    hardware.cpu.intel.aesmd = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable Intel's Architectural Enclave Service Manager for Intel SGX
+        '';
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.intel-aesmd;
+        defaultText = "pkgs.intel-aesmd";
+        description = ''
+          aesmd derivation to use.
+        '';
+      };
+    };
   };
 
 
   ###### implementation
 
-  config = mkIf config.hardware.cpu.intel.updateMicrocode {
-    # Microcode updates must be the first item prepended in the initrd
-    boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
-  };
+  config = mkMerge [
+    (mkIf intel.updateMicrocode {
+      # Microcode updates must be the first item prepended in the initrd
+      boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
+    })
+
+    (mkIf (intel.sgx.enable || intel.aesmd.enable) {
+      boot.kernelModules = [ "isgx" ];
+      boot.extraModulePackages = [ config.boot.kernelPackages.intel-sgx ];
+    })
+
+    (mkIf intel.aesmd.enable {
+      users.groups.aesmd = {
+      };
+
+      users.users.aesmd = {
+        description = "aesmd user";
+        isSystemUser = true;
+      };
+
+      systemd.packages = [ intel.aesmd.package ];
+      systemd.services.aesmd.wantedBy = [ "multi-user.target" ];
+      hardware.cpu.intel.sgx.enable = true;
+    })
+  ];
 
 }
diff --git a/nixos/modules/hardware/intel-sgx.nix b/nixos/modules/hardware/intel-sgx.nix
deleted file mode 100644
index 9d66e59ace33..000000000000
--- a/nixos/modules/hardware/intel-sgx.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-let
-  cfg = config.hardware.cpu.intel.sgx;
-in
-{
-  options = {
-    hardware.cpu.intel.sgx = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = ''
-          Enable SGX.
-          This will allow SGX enclaves to be loaded, assuming SGX is enabled in the BIOS.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-     boot.kernelModules = [ "isgx" ];
-     boot.extraModulePackages = [ config.boot.kernelPackages.intel-sgx ];
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c9bd611863c..fe0dd5f8fced 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,10 +46,9 @@
   ./hardware/brightnessctl.nix
   ./hardware/ckb-next.nix
   ./hardware/cpu/amd-microcode.nix
-  ./hardware/cpu/intel-microcode.nix
+  ./hardware/cpu/intel.nix
   ./hardware/digitalbitbox.nix
   ./hardware/device-tree.nix
-  ./hardware/intel-sgx.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
   ./hardware/ledger.nix
@@ -333,7 +332,6 @@
   ./services/hardware/fwupd.nix
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
-  ./services/hardware/intel-aesmd.nix
   ./services/hardware/irqbalance.nix
   ./services/hardware/lcd.nix
   ./services/hardware/lirc.nix
diff --git a/nixos/modules/services/hardware/intel-aesmd.nix b/nixos/modules/services/hardware/intel-aesmd.nix
deleted file mode 100644
index 11a578a0acaa..000000000000
--- a/nixos/modules/services/hardware/intel-aesmd.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ config, lib, pkgs, utils, ... }:
-
-with lib;
-
-let
-
-  cfg = config.services.intel-aesmd;
-
-in {
-
-  options.services.intel-aesmd = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Enable Intel's Architectural Enclave Service Manager for Intel SGX
-      '';
-    };
-  };
-
-  options.services.intel-aesmd.package = mkOption {
-    type = types.package;
-    default = pkgs.intel-aesmd;
-    defaultText = "pkgs.intel-aesmd";
-    description = ''
-      aesmd derivation to use.
-    '';
-  };
-
-  config = mkIf cfg.enable {
-    users.groups.aesmd = {
-    };
-
-    users.users.aesmd = {
-      description = "aesmd user";
-    };
-
-    environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
-    systemd.services.aesmd.wantedBy = [ "multi-user.target" ];
-    hardware.cpu.intel.sgx.enable = true;
-  };
-}
