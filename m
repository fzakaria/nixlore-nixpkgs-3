From: "exfalso" <0slemi0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mv intel-microcode.nix -> intel.nix
Date: Mon, 21 Oct 2019 13:07:13 +0000
Message-ID: <71529.patch.5128088f2053@nixpkgs.nixlore.dev>
In-Reply-To: <71529@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529/commits/5128088f2053f94a22407580295a42d3f0bd4f67
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/hardware/cpu/intel-microcode.nix  | 29 -------------------
 nixos/modules/hardware/cpu/intel.nix          | 29 +++++++++++++++++++
 2 files changed, 29 insertions(+), 29 deletions(-)
 delete mode 100644 nixos/modules/hardware/cpu/intel-microcode.nix
 create mode 100644 nixos/modules/hardware/cpu/intel.nix

diff --git a/nixos/modules/hardware/cpu/intel-microcode.nix b/nixos/modules/hardware/cpu/intel-microcode.nix
deleted file mode 100644
index acce565fd808..000000000000
--- a/nixos/modules/hardware/cpu/intel-microcode.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-
-  ###### interface
-
-  options = {
-
-    hardware.cpu.intel.updateMicrocode = mkOption {
-      default = false;
-      type = types.bool;
-      description = ''
-        Update the CPU microcode for Intel processors.
-      '';
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf config.hardware.cpu.intel.updateMicrocode {
-    # Microcode updates must be the first item prepended in the initrd
-    boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
-  };
-
-}
diff --git a/nixos/modules/hardware/cpu/intel.nix b/nixos/modules/hardware/cpu/intel.nix
new file mode 100644
index 000000000000..acce565fd808
--- /dev/null
+++ b/nixos/modules/hardware/cpu/intel.nix
@@ -0,0 +1,29 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  ###### interface
+
+  options = {
+
+    hardware.cpu.intel.updateMicrocode = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Update the CPU microcode for Intel processors.
+      '';
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.hardware.cpu.intel.updateMicrocode {
+    # Microcode updates must be the first item prepended in the initrd
+    boot.initrd.prepend = mkOrder 1 [ "${pkgs.microcodeIntel}/intel-ucode.img" ];
+  };
+
+}
