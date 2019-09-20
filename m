From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/onlykey: inline udev rules
Date: Fri, 20 Sep 2019 21:22:12 +0000
Message-ID: <69168.patch.e75e8b954962@nixpkgs.nixlore.dev>
In-Reply-To: <69168@nixpkgs.nixlore.dev>
References: <69168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69168/commits/e75e8b954962d9b6f0633d791a07235891c923de
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/udev-rules/onlykey.nix  | 7 ++++++-
 nixos/modules/hardware/udev-rules/onlykey.udev | 4 ----
 2 files changed, 6 insertions(+), 5 deletions(-)
 delete mode 100644 nixos/modules/hardware/udev-rules/onlykey.udev

diff --git a/nixos/modules/hardware/udev-rules/onlykey.nix b/nixos/modules/hardware/udev-rules/onlykey.nix
index b6820fe01911..837d9f8c8052 100644
--- a/nixos/modules/hardware/udev-rules/onlykey.nix
+++ b/nixos/modules/hardware/udev-rules/onlykey.nix
@@ -26,7 +26,12 @@ with lib;
   ####### implementation
 
   config = mkIf config.hardware.onlykey.enable {
-    services.udev.extraRules = builtin.readFile ./onlykey.udev;
+    services.udev.extraRules = ''
+      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
+      ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
+      SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", GROUP+="plugdev"
+      KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", GROUP+="plugdev"
+    '';
   };
 
 
diff --git a/nixos/modules/hardware/udev-rules/onlykey.udev b/nixos/modules/hardware/udev-rules/onlykey.udev
deleted file mode 100644
index 6583530e5684..000000000000
--- a/nixos/modules/hardware/udev-rules/onlykey.udev
+++ /dev/null
@@ -1,4 +0,0 @@
-ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", ENV{ID_MM_DEVICE_IGNORE}="1"
-ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789A]?", ENV{MTP_NO_PROBE}="1"
-SUBSYSTEMS=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789ABCD]?", GROUP+="plugdev"
-KERNEL=="ttyACM*", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="04[789B]?", GROUP+="plugdev"
