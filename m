From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/i2c: add displays.enable option
Date: Mon, 28 Dec 2026 22:33:10 +0000
Message-ID: <608695.patch.9eed7ac00a8b@nixpkgs.nixlore.dev>
In-Reply-To: <608695@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695/commits/9eed7ac00a8b4ad8ca4f04422929806a83662766
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hardware.i2c.enable` opens every i2c bus to locally logged-in users.
This can include the SMBus that the memory modules are connected to.
Programs that set the brightness of external monitors only need the
buses of displays.
---
 nixos/modules/hardware/i2c.nix | 51 ++++++++++++++++++++++------------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/hardware/i2c.nix b/nixos/modules/hardware/i2c.nix
index 0ca6e82dc402..62ad1d0ffb28 100644
--- a/nixos/modules/hardware/i2c.nix
+++ b/nixos/modules/hardware/i2c.nix
@@ -21,30 +21,47 @@ in
       default = "i2c";
       description = ''
         Grant access to i2c devices (/dev/i2c-*) to users in this group.
+        This only applies to [](#opt-hardware.i2c.enable).
       '';
     };
-  };
 
-  config = lib.mkIf cfg.enable {
+    displays.enable = lib.mkEnableOption ''
+      access to the i2c buses of PCI graphics cards, for example to control the
+      brightness of external monitors. Access is granted to any user with a
+      seat, meaning logged on the computer locally.
 
-    boot.kernelModules = [ "i2c-dev" ];
+      This does not require [](#opt-hardware.i2c.enable), which grants access to
+      every bus'';
+  };
 
-    users.groups = lib.mkIf (cfg.group == "i2c") {
-      i2c = { };
-    };
+  config = lib.mkMerge [
+    (lib.mkIf (cfg.enable || cfg.displays.enable) {
+      boot.kernelModules = [ "i2c-dev" ];
+    })
 
-    services.udev.packages = lib.singleton (
-      pkgs.writeTextFile {
-        name = "i2c-udev-rules";
-        text = ''
-          # allow group ${cfg.group} and users with a seat use of i2c devices
-          ACTION!="remove", KERNEL=="i2c-[0-9]*", TAG+="uaccess", GROUP="${cfg.group}", MODE="660"
-        '';
-        destination = "/etc/udev/rules.d/70-i2c.rules";
-      }
-    );
+    (lib.mkIf cfg.enable {
+      users.groups = lib.mkIf (cfg.group == "i2c") {
+        i2c = { };
+      };
 
-  };
+      services.udev.packages = lib.singleton (
+        pkgs.writeTextFile {
+          name = "i2c-udev-rules";
+          text = ''
+            # allow group ${cfg.group} and users with a seat use of i2c devices
+            ACTION!="remove", KERNEL=="i2c-[0-9]*", TAG+="uaccess", GROUP="${cfg.group}", MODE="660"
+          '';
+          destination = "/etc/udev/rules.d/70-i2c.rules";
+        }
+      );
+    })
+
+    (lib.mkIf cfg.displays.enable {
+      # ddcutil's udev rule gives locally logged-in users access to the i2c buses
+      # of PCI graphics cards without requiring membership in `cfg.group`.
+      services.udev.packages = [ pkgs.ddcutil ];
+    })
+  ];
 
   meta.maintainers = [ lib.maintainers.rnhmjoj ];
 
