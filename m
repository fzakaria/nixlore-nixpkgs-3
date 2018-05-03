From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/modules/services/hardware/ledger: init
Date: Thu, 03 May 2018 22:40:06 +0000
Message-ID: <39950.patch.bb19d7aebcc1@nixpkgs.nixlore.dev>
In-Reply-To: <39950@nixpkgs.nixlore.dev>
References: <39950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39950/commits/bb19d7aebcc1e6335185b66ffe06fac6ef19b5a8
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/services/hardware/ledger.nix | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 nixos/modules/services/hardware/ledger.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 505c5497d36d..95abd3bcbe99 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -252,6 +252,7 @@
   ./services/hardware/interception-tools.nix
   ./services/hardware/irqbalance.nix
   ./services/hardware/lcd.nix
+  ./services/hardware/ledger.nix
   ./services/hardware/nvidia-optimus.nix
   ./services/hardware/pcscd.nix
   ./services/hardware/pommed.nix
diff --git a/nixos/modules/services/hardware/ledger.nix b/nixos/modules/services/hardware/ledger.nix
new file mode 100644
index 000000000000..b3ee4714e82f
--- /dev/null
+++ b/nixos/modules/services/hardware/ledger.nix
@@ -0,0 +1,22 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.hardware.ledger;
+in {
+  options = {
+    hardware.ledger = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable Ledger hardware support.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.ledger-udev-rules ];
+  };
+}
