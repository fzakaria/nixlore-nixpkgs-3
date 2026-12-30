From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/unsynapsed: init
Date: Wed, 30 Dec 2026 16:15:40 +0000
Message-ID: <609488.patch.a1f3289a9d71@nixpkgs.nixlore.dev>
In-Reply-To: <609488@nixpkgs.nixlore.dev>
References: <609488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609488/commits/a1f3289a9d71c0c5b376d9496e65188fea98d142
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `programs.unsynapsed` module

Typical configuration,

```nix
programs = {
	unsynapsed = {
		enable = true;

    devices = [
      { productId = "00b4"; interface = 0; } # Mouse: Razer Naga V2 Hyperspeed
		];
	};
};
```

Assisted-by: DeepSeek Harness 0.2.3-alpha.4 (deepseek-flash)
---
 nixos/modules/programs/unsynapsed.nix | 123 ++++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 nixos/modules/programs/unsynapsed.nix

diff --git a/nixos/modules/programs/unsynapsed.nix b/nixos/modules/programs/unsynapsed.nix
new file mode 100644
index 000000000000..84eb440b0c05
--- /dev/null
+++ b/nixos/modules/programs/unsynapsed.nix
@@ -0,0 +1,123 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.unsynapsed;
+
+  mkDeviceRule =
+    device:
+    let
+      vendorId = lib.toLower device.vendorId;
+      productId = lib.toLower device.productId;
+      interface = lib.fixedWidthString 2 "0" (lib.toLower (lib.toHexString device.interface));
+      marker = ".UNSYNAPSED_${lib.toUpper vendorId}_${lib.toUpper productId}_${interface}";
+    in
+    ''
+      ${lib.concatStringsSep ", " [
+        ''ACTION=="add|change"''
+        ''SUBSYSTEM=="hidraw"''
+        ''SUBSYSTEMS=="usb"''
+        ''ATTRS{bInterfaceClass}=="03"''
+        ''ATTRS{bInterfaceNumber}=="${interface}"''
+        ''ENV{${marker}}="1"''
+      ]}
+      ${lib.concatStringsSep ", " [
+        ''SUBSYSTEM=="hidraw"''
+        ''ENV{${marker}}="1"''
+        ''ATTRS{idVendor}=="${vendorId}"''
+        ''ATTRS{idProduct}=="${productId}"''
+        ''TAG+="uaccess"''
+      ]}
+    '';
+in
+{
+  options.programs.unsynapsed = {
+    enable = lib.mkEnableOption "UnSynapsed";
+
+    package = lib.mkPackageOption pkgs "unsynapsed" { };
+
+    devices = lib.mkOption {
+      type = lib.types.listOf (
+        lib.types.submodule {
+          options = {
+
+            vendorId = lib.mkOption {
+              type = lib.types.strMatching "[0-9a-fA-F]{4}";
+              default = "1532";
+              description = ''
+                Four-digit hexadecimal USB vendor ID. It's the first part
+                of the connection Id (`1532` in `1532:00b4`).
+
+                Defaults to Razer's USB Vendor ID (`1532`).
+
+                UnSynapsed reports this ID when it cannot open a device.
+                `UnSynapsed --catalog` lists known connection IDs, and
+                Settings > Devices > Linux device permissions shows the
+                product and interface for the selected device.
+              '';
+            };
+
+            productId = lib.mkOption {
+              type = lib.types.strMatching "[0-9a-fA-F]{4}";
+              example = "00b4";
+              description = ''
+                Four-digit hexadecimal USB product ID: the part after the
+                vendor ID in the connection ID (for example, `00b4` in
+                `1532:00b4`).
+
+                UnSynapsed reports this ID when it cannot open a device.
+                `UnSynapsed --catalog` lists known connection IDs, and
+                Settings > Devices > Linux device permissions shows the
+                product and interface for the selected device.
+              '';
+            };
+
+            interface = lib.mkOption {
+              type = lib.types.ints.between 0 255;
+              default = 0;
+              example = 0;
+              description = ''
+                USB interface number of the device's HID control interface.
+
+                UnSynapsed reports this number when it is denied access to
+                the device and shows it under Settings > Devices > Linux
+                device permissions.
+              '';
+            };
+          };
+        }
+      );
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          {
+            productId = "00b4";
+            interface = 0;
+          }
+        ]
+      '';
+      description = ''
+        Additional devices to grant the active desktop user access to. The
+        generated udev rules match only the specified USB product and HID
+        interface. The optional rules bundled with UnSynapsed are installed
+        separately.
+
+        The product ID and interface number are reported when UnSynapsed
+        cannot open a device and are shown under Settings > Devices > Linux
+        device permissions.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+    services.udev.extraRules = lib.concatMapStrings mkDeviceRule cfg.devices;
+  };
+
+  meta.maintainers = pkgs.unsynapsed.meta.maintainers;
+}
