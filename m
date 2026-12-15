From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/facter: remove per-interface DHCP configuration
Date: Tue, 15 Dec 2026 14:55:54 +0000
Message-ID: <602801.patch.02ea1e1863d4@nixpkgs.nixlore.dev>
In-Reply-To: <602801@nixpkgs.nixlore.dev>
References: <602801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602801/commits/02ea1e1863d4dad3c658ee73f69425e42d32a430
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Facter networking module set networking.interfaces.<name>.useDHCP =
lib.mkDefault true for each network interface in the report. NixOS
implements its networking options with scripted networking or
systemd-networkd. With the default networking.useDHCP = true, both
already enable DHCP on Ethernet and Wi-Fi interfaces, so the entries
added nothing there. They also caused problems:

- With systemd-networkd, their 40-<name> networks took precedence over
  the generic DHCP networks, so Wi-Fi lost the route metric of 1025 that
  makes Ethernet preferred.
- NetworkManager and ConnMan set networking.useDHCP to false, but dhcpcd
  still started next to them for the detected interfaces.
- The module's networking.useDHCP = lib.mkDefault true conflicted with
  the mkDefault false that networking.ifstate sets, so enabling both
  failed evaluation.
- Like any networking.interfaces entry, they added per-interface
  proxy_arp and use_tempaddr sysctls. systemd-sysctl logged a warning
  for each one when it ran before the interface appeared.

Remove the networking.interfaces entries and the networking.useDHCP
default together with hardware.facter.detected.dhcp.{enable,interfaces}.

Systems that set networking.useDHCP = false but want DHCP on some
detected interfaces now have to enable it per interface. Under
systemd-networkd, the same applies to interfaces that are neither
Ethernet nor Wi-Fi, even with networking.useDHCP = true.

Closes: #495271
---
 .../manual/release-notes/rl-2705.section.md   |  5 ++
 nixos/modules/hardware/facter/facter.md       |  2 +-
 .../hardware/facter/networking/default.nix    | 77 ++++---------------
 3 files changed, 22 insertions(+), 62 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f93d20727a38..55b4a6a00280 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -33,6 +33,11 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `hardware.facter.detected.dhcp.enable` and `hardware.facter.detected.dhcp.interfaces` have been removed.
+  Facter no longer sets `networking.interfaces.<name>.useDHCP` for the interfaces in its report, so DHCP follows [](#opt-networking.useDHCP) as on systems without Facter.
+  If you set `networking.useDHCP = false` but want DHCP on some of those interfaces, set [](#opt-networking.interfaces._name_.useDHCP) to `true` for them.
+  Under systemd-networkd, WWAN modems and other interfaces that are neither Ethernet nor Wi-Fi need this setting even with `networking.useDHCP = true`.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/hardware/facter/facter.md b/nixos/modules/hardware/facter/facter.md
index fac440d64970..d42bfdf2e898 100644
--- a/nixos/modules/hardware/facter/facter.md
+++ b/nixos/modules/hardware/facter/facter.md
@@ -51,7 +51,7 @@ Based on the hardware report, NixOS Facter automatically configures:
 - **Boot**: Configures UEFI support and loads initrd modules for storage controllers, disks, and input devices
 - **Virtualization**: Detects VMs (QEMU/KVM, VirtualBox, Hyper-V, Parallels) and enables appropriate guest support
 - **Graphics**: Enables [](#opt-hardware.graphics.enable) and loads GPU kernel modules
-- **Networking**: Configures DHCP on detected interfaces and enables WiFi firmware
+- **Networking**: Enables WiFi firmware
 - **Bluetooth**: Enables [](#opt-hardware.bluetooth.enable) when hardware is detected
 - **Fingerprint**: Enables [](#opt-services.fprintd.enable) for supported readers
 - **Cameras**: Enables [](#opt-hardware.ipu6.enable) for Intel IPU6 webcams
diff --git a/nixos/modules/hardware/facter/networking/default.nix b/nixos/modules/hardware/facter/networking/default.nix
index 1ad1229cb44e..e67e7b868ebf 100644
--- a/nixos/modules/hardware/facter/networking/default.nix
+++ b/nixos/modules/hardware/facter/networking/default.nix
@@ -1,69 +1,24 @@
-{ config, lib, ... }:
+{ lib, ... }:
 let
-  # Filter network interfaces from facter report to only those suitable for DHCP
-  physicalInterfaces = lib.filter (
-    iface:
-    # Only include network interfaces suitable for DHCP:
-    # - Ethernet (most common)
-    # - WLAN (WiFi)
-    # - USB-Link (USB network adapters, tethering)
-    # - Network Interface (generic/unknown type)
-    # This implicitly excludes: Loopback, mainframe-specific interfaces (CTC, IUCV, HSI, ESCON)
-    # See: https://github.com/numtide/hwinfo/blob/ea251a74b88dcd53aebdd381194ab43d10fbbd79/src/ids/src/class#L817-L874
-    let
-      validTypes = [
-        "Ethernet"
-        "WLAN"
-        "USB-Link"
-        "Network Interface"
-      ];
-    in
-    lib.elem (iface.sub_class.name or "") validTypes
-  ) (config.hardware.facter.report.hardware.network_interface or [ ]);
-
-  # Extract interface names from unix_device_names
-  detectedInterfaceNames = lib.concatMap (iface: iface.unix_device_names or [ ]) physicalInterfaces;
-
-  # Get the interface names from the configuration (which defaults to detectedInterfaceNames)
-  interfaceNames = config.hardware.facter.detected.dhcp.interfaces;
-
-  # Generate per-interface DHCP config
-  perInterfaceConfig = lib.listToAttrs (
-    lib.map (name: {
-      inherit name;
-      value = {
-        useDHCP = lib.mkDefault true;
-      };
-    }) interfaceNames
-  );
+  removalReason = "Facter no longer sets `networking.interfaces.<name>.useDHCP` for the interfaces in its report, so DHCP follows `networking.useDHCP` as on systems without Facter. To enable DHCP on specific interfaces, set `networking.interfaces.<name>.useDHCP` to `true`.";
 in
 {
   imports = [
     ./initrd.nix
     ./intel.nix
+    (lib.mkRemovedOptionModule [
+      "hardware"
+      "facter"
+      "detected"
+      "dhcp"
+      "enable"
+    ] removalReason)
+    (lib.mkRemovedOptionModule [
+      "hardware"
+      "facter"
+      "detected"
+      "dhcp"
+      "interfaces"
+    ] removalReason)
   ];
-
-  options.hardware.facter.detected.dhcp = {
-    enable = lib.mkEnableOption "Facter dhcp module" // {
-      default = builtins.length config.hardware.facter.report.hardware.network_interface or [ ] > 0;
-      defaultText = "hardware dependent";
-    };
-
-    interfaces = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = detectedInterfaceNames;
-      defaultText = lib.literalExpression "automatically detected from facter report";
-      description = "List of network interface names to configure with DHCP. Defaults to auto-detected physical interfaces.";
-      example = [
-        "eth0"
-        "wlan0"
-      ];
-    };
-  };
-  config = lib.mkIf (config.hardware.facter.enable && config.hardware.facter.detected.dhcp.enable) {
-    networking.useDHCP = lib.mkDefault true;
-
-    # Per-interface DHCP configuration
-    networking.interfaces = perInterfaceConfig;
-  };
 }
