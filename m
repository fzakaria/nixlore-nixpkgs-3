From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos: add hardware.enableAllUdevRules
Date: Fri, 20 Sep 2019 21:22:14 +0000
Message-ID: <69168.patch.254419aa2271@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/254419aa227148434f2393eaadb791207297c603
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used to enable all of the udev-rules modules we provide.
Makes it easier when you aren’t sure what hardware you will be having.
Should all be simple text files with no extra dependencies.
---
 nixos/modules/hardware/all-udev-rules.nix | 32 +++++++++++++++++++++++
 nixos/modules/module-list.nix             |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/modules/hardware/all-udev-rules.nix

diff --git a/nixos/modules/hardware/all-udev-rules.nix b/nixos/modules/hardware/all-udev-rules.nix
new file mode 100644
index 000000000000..777a82a7ff05
--- /dev/null
+++ b/nixos/modules/hardware/all-udev-rules.nix
@@ -0,0 +1,32 @@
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
+    hardware.enableAllUdevRules = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Turn on this option if you want to enable all the udev rules we have.
+      '';
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = mkIf config.hardware.enableAllUdevRules {
+    hardware.digitalbitbox.enable = true;
+    hardware.ledger.enable = true;
+    hardware.logitech.enable = true;
+    hardware.nitrokey.enable = true;
+    hardware.onlykey.enable = true;
+    hardware.usbWwan.enable = true;
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bb382fdbc043..c8a430d451f6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -41,6 +41,7 @@
   ./config/vte.nix
   ./config/zram.nix
   ./hardware/all-firmware.nix
+  ./hardware/all-udev-rules.nix
   ./hardware/ckb-next.nix
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
