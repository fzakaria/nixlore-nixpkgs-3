From: "Andreas Brenk" <mail@andreasbrenk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware: add udev rules for Ledger Nano S
Date: Thu, 25 Oct 2018 14:48:39 +0000
Message-ID: <49106.patch.cbd08f635c87@nixpkgs.nixlore.dev>
In-Reply-To: <49106@nixpkgs.nixlore.dev>
References: <49106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49106/commits/cbd08f635c872cc04203f88397b43c45f8a547aa
X-GitHub-Login: abrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are enabled using the option

  hardware.ledger-nano-s.enabled = true;
---
 nixos/modules/hardware/ledger-nano-s.nix | 32 ++++++++++++++++++++++++
 nixos/modules/module-list.nix            |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/modules/hardware/ledger-nano-s.nix

diff --git a/nixos/modules/hardware/ledger-nano-s.nix b/nixos/modules/hardware/ledger-nano-s.nix
new file mode 100644
index 000000000000..3a631c733822
--- /dev/null
+++ b/nixos/modules/hardware/ledger-nano-s.nix
@@ -0,0 +1,32 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.ledger-nano-s;
+
+in
+
+{
+  options.hardware.ledger-nano-s = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enables udev rules for Ledger Nano S devices (https://www.ledger.com/products/ledger-nano-s).
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = lib.singleton (pkgs.writeTextFile {
+      name = "ledger-nano-s-udev-rules";
+      destination = "/etc/udev/rules.d/51-ledger-nano-s.rules";
+      text = ''
+        SUBSYSTEMS=="usb", ATTRS{manufacturer}=="Ledger", ATTRS{product}=="Nano S", ENV{ID_SECURITY_TOKEN}="1"
+      '';
+    });
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5b308987958c..aaa6c88ae833 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -40,6 +40,7 @@
   ./hardware/digitalbitbox.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
+  ./hardware/ledger-nano-s.nix
   ./hardware/mcelog.nix
   ./hardware/network/b43.nix
   ./hardware/nitrokey.nix
