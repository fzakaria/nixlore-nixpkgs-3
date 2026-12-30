From: "Dietrich Daroch" <Dietrich@Daroch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/unsynapsed: init
Date: Wed, 30 Dec 2026 16:15:40 +0000
Message-ID: <609488.patch.932e1c85c318@nixpkgs.nixlore.dev>
In-Reply-To: <609488@nixpkgs.nixlore.dev>
References: <609488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609488/commits/932e1c85c318ef1916db262f08842cb8989742de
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
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/unsynapsed.nix         | 134 ++++++++++++++++++
 3 files changed, 137 insertions(+)
 create mode 100644 nixos/modules/programs/unsynapsed.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..041cd3538073 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -26,6 +26,8 @@
 
 - [Nightjar](https://rubylight.de/nightjar/), a game streaming client for Moonlight-compatible hosts. Available as [programs.nightjar](#opt-programs.nightjar.enable).
 
+- [UnSynapsed](https://github.com/remesis/UnSynapsed/), an offline, open-source desktop app for configuring Razer devices. Available as [programs.unsynapsed](#opt-programs.unsynapsed.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..8c5634f87cd0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -361,6 +361,7 @@
   ./programs/turbovnc.nix
   ./programs/udevil.nix
   ./programs/unifi-endpoint.nix
+  ./programs/unsynapsed.nix
   ./programs/upki.nix
   ./programs/usbtop.nix
   ./programs/vim.nix
diff --git a/nixos/modules/programs/unsynapsed.nix b/nixos/modules/programs/unsynapsed.nix
new file mode 100644
index 000000000000..4f1e9e92e62a
--- /dev/null
+++ b/nixos/modules/programs/unsynapsed.nix
@@ -0,0 +1,134 @@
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
+  # Makes udev rules for a given device so the HID interface of it gets `uaccess`.
+  # 1. Tag HID (03) Interface with ".UNSYNAPSED_<VENDOR>_<PRODUCT>_<INTERFACE>"
+  # 2. Give `uaccess` to the tagged device + interface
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
+
+  udevRules = pkgs.writeTextFile {
+    name = "unsynapsed-udev-rules";
+    destination = "/etc/udev/rules.d/70-unsynapsed.rules";
+    text = lib.concatMapStrings mkDeviceRule cfg.devices;
+  };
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
+    # NOTE: `services.udev.extraRules` would land in 99-*.rules, but our rules
+    # need to precede 73-seat-late.rules which process TAG+="uaccess" for users
+    # on the active local seat.
+    services.udev.packages = [ cfg.package ] ++ lib.optional (cfg.devices != [ ]) udevRules;
+  };
+
+  meta.maintainers = pkgs.unsynapsed.meta.maintainers;
+}
