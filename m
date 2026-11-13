From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/various: fix misusages of mkEnableOption
Date: Fri, 13 Nov 2026 18:49:07 +0000
Message-ID: <587800.patch.5262c0667aac@nixpkgs.nixlore.dev>
In-Reply-To: <587800@nixpkgs.nixlore.dev>
References: <587800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587800/commits/5262c0667aac19494bb2af167651e3c2ac65c5e0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/service.nix                      |  8 +++-
 nixos/modules/config/i18n.nix                 |  2 +-
 nixos/modules/config/xdg/autostart.nix        | 13 +++---
 nixos/modules/hardware/all-hardware.nix       |  2 +-
 nixos/modules/hardware/facter/bluetooth.nix   |  2 +-
 .../modules/hardware/facter/graphics/amd.nix  |  2 +-
 .../hardware/facter/graphics/default.nix      |  2 +-
 .../hardware/facter/virtualisation.nix        | 12 ++---
 nixos/modules/hardware/video/nvidia.nix       |  8 ++--
 nixos/modules/installer/tools/tools.nix       |  2 +-
 nixos/modules/programs/amnezia-vpn.nix        |  2 +-
 nixos/modules/programs/coolercontrol.nix      |  2 +-
 .../programs/git-worktree-switcher.nix        |  2 +-
 nixos/modules/programs/git.nix                |  2 +-
 .../modules/programs/nix-required-mounts.nix  | 46 +++++++++++--------
 nixos/modules/programs/opengamepadui.nix      | 16 ++++---
 nixos/modules/programs/rush.nix               |  2 +-
 nixos/modules/programs/solaar.nix             |  4 +-
 nixos/modules/programs/wayland/dwl.nix        |  4 +-
 nixos/modules/programs/wayland/pinnacle.nix   | 10 ++--
 nixos/modules/programs/ydotool.nix            |  2 +-
 nixos/modules/security/run0.nix               |  4 +-
 .../services/cluster/rancher/default.nix      |  2 +-
 .../services/development/vsmartcard-vpcd.nix  |  2 +-
 .../services/display-managers/phrog.nix       | 13 +++---
 .../services/hardware/bitbox-bridge.nix       |  2 +-
 .../modules/services/hardware/ddccontrol.nix  |  2 +-
 nixos/modules/services/mail/postsrsd.nix      |  2 +-
 nixos/modules/services/misc/conman.nix        |  4 +-
 nixos/modules/services/misc/omnom.nix         |  8 +++-
 nixos/modules/services/misc/spoolman.nix      |  2 +-
 .../monitoring/prometheus/exporters/mqtt.nix  | 20 ++++++--
 nixos/modules/services/monitoring/thanos.nix  |  3 +-
 .../services/network-filesystems/moosefs.nix  |  4 +-
 .../services/networking/ax25/axports.nix      |  2 +-
 .../modules/services/networking/easytier.nix  | 10 ++--
 .../modules/services/networking/headplane.nix |  4 +-
 .../modules/services/networking/libreqos.nix  | 10 ++--
 nixos/modules/services/networking/lxmd.nix    |  2 +-
 nixos/modules/services/networking/ncps.nix    | 30 ++++++------
 nixos/modules/services/networking/netplan.nix |  2 +-
 nixos/modules/services/networking/nordvpn.nix |  2 +-
 nixos/modules/services/networking/omada.nix   |  2 +-
 nixos/modules/services/networking/rnsd.nix    |  2 +-
 .../modules/services/networking/thelounge.nix |  2 +-
 .../modules/services/networking/wstunnel.nix  |  4 +-
 nixos/modules/services/networking/zapret.nix  |  2 +-
 nixos/modules/services/networking/zenohd.nix  |  2 +-
 nixos/modules/services/security/tinyauth.nix  |  2 +-
 .../modules/services/torrent/qbit-manage.nix  |  6 ++-
 .../modules/services/video/broadcast-box.nix  |  4 +-
 nixos/modules/services/web-apps/bulwark.nix   |  2 +-
 nixos/modules/services/web-apps/dashy.nix     |  2 +-
 nixos/modules/services/web-apps/ente.nix      |  2 +-
 nixos/modules/services/web-apps/grimmory.nix  |  2 +-
 nixos/modules/services/web-apps/homer.nix     |  2 +-
 nixos/modules/services/web-apps/karakeep.nix  |  2 +-
 .../modules/services/web-apps/linkwarden.nix  |  2 +-
 .../services/web-apps/meme-bingo-web.nix      |  8 ++--
 .../web-apps/nextjs-ollama-llm-ui.nix         |  2 +-
 nixos/modules/services/web-apps/oncall.nix    |  4 +-
 .../modules/services/web-apps/onlyoffice.nix  |  2 +-
 .../modules/services/web-apps/privatebin.nix  |  3 +-
 nixos/modules/services/web-apps/stash.nix     |  4 +-
 .../modules/services/web-apps/strichliste.nix |  2 +-
 nixos/modules/services/web-apps/websurfx.nix  |  4 +-
 nixos/modules/services/web-servers/send.nix   |  2 +-
 .../modules/system/activation/nixos-init.nix  |  2 +-
 nixos/modules/system/boot/tzpfms.nix          |  2 +-
 nixos/modules/virtualisation/incus.nix        |  4 +-
 nixos/tests/incus/incus-tests-module.nix      |  2 +-
 pkgs/by-name/lo/local-ai/module.nix           |  2 +-
 72 files changed, 202 insertions(+), 156 deletions(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..da57e291cfdf 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -193,8 +193,12 @@ in
     notificationProtocol = mkOption {
       type = types.submodule {
         options = {
-          systemd = mkEnableOption "Whether the service supports systemd-notify.";
-          s6 = mkEnableOption "Whether the service supports s6-notify.";
+          systemd = mkEnableOption "" // {
+            description = "Whether the service supports systemd-notify.";
+          };
+          s6 = mkEnableOption "" // {
+            description = "Whether the service supports s6-notify.";
+          };
         };
       };
       description = ''
diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 5b9d862db823..fe2f82d37770 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -162,7 +162,7 @@ in
         using `localectl set-locale` and `localectl set-keymap`.
         When disabled (the default), these settings are managed declaratively
         through {option}`i18n.defaultLocale`, {option}`i18n.extraLocaleSettings`,
-        and {option}`console.keyMap`.
+        and {option}`console.keyMap`
       '';
 
     };
diff --git a/nixos/modules/config/xdg/autostart.nix b/nixos/modules/config/xdg/autostart.nix
index 46c90ae1793a..5c28d578db10 100644
--- a/nixos/modules/config/xdg/autostart.nix
+++ b/nixos/modules/config/xdg/autostart.nix
@@ -6,17 +6,18 @@
 
   options.xdg.autostart = {
     enable =
-      lib.mkEnableOption "auto-starting of desktop applications according to the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest)."
+      lib.mkEnableOption "auto-starting of desktop applications according to the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest)"
       // lib.mkOption {
         default = true;
       };
     install =
-      lib.mkEnableOption ''
-        install desktop files following the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest) into `/etc/xdg/autostart/`.
-
-        These are handled by your desktop environment or [`systemd-xdg-autostart-generator`](https://www.freedesktop.org/software/systemd/man/latest/systemd-xdg-autostart-generator.html).
-      ''
+      lib.mkEnableOption ""
       // lib.mkOption {
+        description = ''
+          Whether to install desktop files following the [XDG Autostart specification](https://specifications.freedesktop.org/autostart-spec/latest) into `/etc/xdg/autostart/`.
+
+          These are handled by your desktop environment or [`systemd-xdg-autostart-generator`](https://www.freedesktop.org/software/systemd/man/latest/systemd-xdg-autostart-generator.html).
+        '';
         default = true;
       };
   };
diff --git a/nixos/modules/hardware/all-hardware.nix b/nixos/modules/hardware/all-hardware.nix
index 9b7240e0bd30..e835b9ae810f 100644
--- a/nixos/modules/hardware/all-hardware.nix
+++ b/nixos/modules/hardware/all-hardware.nix
@@ -15,7 +15,7 @@ in
 {
 
   options = {
-    hardware.enableAllHardware = lib.mkEnableOption "Enable support for most hardware";
+    hardware.enableAllHardware = lib.mkEnableOption "support for most hardware";
   };
 
   config = lib.mkIf config.hardware.enableAllHardware {
diff --git a/nixos/modules/hardware/facter/bluetooth.nix b/nixos/modules/hardware/facter/bluetooth.nix
index 5294589269f4..e18d225a552f 100644
--- a/nixos/modules/hardware/facter/bluetooth.nix
+++ b/nixos/modules/hardware/facter/bluetooth.nix
@@ -1,7 +1,7 @@
 { lib, config, ... }:
 {
   options.hardware.facter.detected.bluetooth.enable =
-    lib.mkEnableOption "Enable the Facter bluetooth module"
+    lib.mkEnableOption "the Facter bluetooth module"
     // {
       default = builtins.length (config.hardware.facter.report.hardware.bluetooth or [ ]) > 0;
       defaultText = "hardware dependent";
diff --git a/nixos/modules/hardware/facter/graphics/amd.nix b/nixos/modules/hardware/facter/graphics/amd.nix
index fd1b670edac1..42d5856a8a63 100644
--- a/nixos/modules/hardware/facter/graphics/amd.nix
+++ b/nixos/modules/hardware/facter/graphics/amd.nix
@@ -5,7 +5,7 @@ let
 in
 {
   options.hardware.facter.detected.graphics = {
-    amd.enable = lib.mkEnableOption "Enable the AMD Graphics module" // {
+    amd.enable = lib.mkEnableOption "the AMD Graphics module" // {
       default = builtins.elem "amdgpu" (
         facterLib.collectDrivers (config.hardware.facter.report.hardware.graphics_card or [ ])
       );
diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
index f294c3b2ae5e..f36f2f8171a6 100644
--- a/nixos/modules/hardware/facter/graphics/default.nix
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -8,7 +8,7 @@ in
     ./amd.nix
   ];
   options.hardware.facter.detected = {
-    graphics.enable = lib.mkEnableOption "Enable the Graphics module" // {
+    graphics.enable = lib.mkEnableOption "the Graphics module" // {
       default = builtins.length (config.hardware.facter.report.hardware.monitor or [ ]) > 0;
       defaultText = "hardware dependent";
     };
diff --git a/nixos/modules/hardware/facter/virtualisation.nix b/nixos/modules/hardware/facter/virtualisation.nix
index cf34ca5eea4d..21ada5f604e6 100644
--- a/nixos/modules/hardware/facter/virtualisation.nix
+++ b/nixos/modules/hardware/facter/virtualisation.nix
@@ -10,7 +10,7 @@ let
 in
 {
   options.hardware.facter.detected.virtualisation = {
-    virtio_scsi.enable = lib.mkEnableOption "Enable the Facter Virtualisation Virtio SCSI module" // {
+    virtio_scsi.enable = lib.mkEnableOption "the Facter Virtualisation Virtio SCSI module" // {
       default = lib.any (
         { vendor, device, ... }:
         # vendor (0x1af4) Red Hat, Inc.
@@ -24,15 +24,15 @@ in
       ) (report.hardware.scsi or [ ]);
       defaultText = "hardware dependent";
     };
-    oracle.enable = lib.mkEnableOption "Enable the Facter Virtualisation Oracle module" // {
+    oracle.enable = lib.mkEnableOption "the Facter Virtualisation Oracle module" // {
       default = report.virtualisation or null == "oracle";
       defaultText = "environment dependent";
     };
-    parallels.enable = lib.mkEnableOption "Enable the Facter Virtualisation Parallels module" // {
+    parallels.enable = lib.mkEnableOption "the Facter Virtualisation Parallels module" // {
       default = report.virtualisation or null == "parallels";
       defaultText = "environment dependent";
     };
-    qemu.enable = lib.mkEnableOption "Enable the Facter Virtualisation Qemu module" // {
+    qemu.enable = lib.mkEnableOption "the Facter Virtualisation Qemu module" // {
       default = builtins.elem (report.virtualisation or null) [
         "qemu"
         "kvm"
@@ -40,12 +40,12 @@ in
       ];
       defaultText = "environment dependent";
     };
-    hyperv.enable = lib.mkEnableOption "Enable the Facter Virtualisation Hyper-V module" // {
+    hyperv.enable = lib.mkEnableOption "the Facter Virtualisation Hyper-V module" // {
       default = report.virtualisation or null == "microsoft";
       defaultText = "environment dependent";
     };
     # no virtualisation detected
-    none.enable = lib.mkEnableOption "Enable the Facter Virtualisation None module" // {
+    none.enable = lib.mkEnableOption "the Facter Virtualisation None module" // {
       default = report.virtualisation or null == "none";
       defaultText = "environment dependent";
     };
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 32bb250da94e..23e26f9d467f 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -107,7 +107,7 @@ in
         See the NVIDIA Fabric Manager User Guide for details:
         <https://docs.nvidia.com/datacenter/tesla/fabric-manager-user-guide/>
         Chapters: "Systems Using Fourth Generation NVSwitches" and
-        "Getting Started with NVLink Subnet Manager".
+        "Getting Started with NVLink Subnet Manager"
       '';
 
       datacenter.nvswitch.settings = lib.mkOption {
@@ -178,7 +178,7 @@ in
           NVIDIA driver support for kernel suspend notifiers, which allows the driver
           to be notified of suspend and resume events by the kernel, rather than
           relying on systemd services.
-          Requires NVIDIA driver version 595 or newer, and the open source kernel modules.
+          Requires NVIDIA driver version 595 or newer, and the open source kernel modules
         ''
         // {
           default = useOpenModules && lib.versionAtLeast nvidia_x11.version "595";
@@ -204,7 +204,7 @@ in
 
           Enabling this and using version 545 or newer of the proprietary NVIDIA
           driver causes it to provide its own framebuffer device, which can cause
-          Wayland compositors to work when they otherwise wouldn't.
+          Wayland compositors to work when they otherwise wouldn't
         ''
         // {
           default = lib.versionAtLeast cfg.package.version "535";
@@ -303,7 +303,7 @@ in
 
         Example usage: `nvidia-offload sauerbraten_client`
 
-        This script can be renamed with {option}`hardware.nvidia.prime.offload.offloadCmdMainProgram`.
+        This script can be renamed with {option}`hardware.nvidia.prime.offload.offloadCmdMainProgram`
       '';
       prime.offload.offloadCmdMainProgram = lib.mkOption {
         type = lib.types.str;
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index c0c39e0803ad..d4e981df1079 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -345,7 +345,7 @@ in
             can find a target-architecture agent at
             {file}`<toplevel>/sw/bin/polkit-stdin-agent` after copying the
             closure (which is required for cross-architecture deploys and
-            mismatched nixpkgs revisions to work).
+            mismatched nixpkgs revisions to work)
           '';
 
           config = lib.mkIf config.system.tools.nixos-rebuild.enableRun0Elevation {
diff --git a/nixos/modules/programs/amnezia-vpn.nix b/nixos/modules/programs/amnezia-vpn.nix
index 069f15f7a76a..e1d96edee301 100644
--- a/nixos/modules/programs/amnezia-vpn.nix
+++ b/nixos/modules/programs/amnezia-vpn.nix
@@ -9,7 +9,7 @@ let
 in
 {
   options.programs.amnezia-vpn = {
-    enable = lib.mkEnableOption "The AmneziaVPN client";
+    enable = lib.mkEnableOption "the AmneziaVPN client";
     package = lib.mkPackageOption pkgs "amnezia-vpn" { };
   };
 
diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index e96c26026990..ab0d2651bb13 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -19,7 +19,7 @@ in
         support for CoolerControl service plugins.
 
         Declares the `${pluginUser}` system user and group that unprivileged plugins run
-        as.
+        as
       '';
     };
   };
diff --git a/nixos/modules/programs/git-worktree-switcher.nix b/nixos/modules/programs/git-worktree-switcher.nix
index e96e57eeb0f2..36852e9af59f 100644
--- a/nixos/modules/programs/git-worktree-switcher.nix
+++ b/nixos/modules/programs/git-worktree-switcher.nix
@@ -22,7 +22,7 @@ in
 {
   options = {
     programs.git-worktree-switcher = {
-      enable = lib.mkEnableOption "git-worktree-switcher, switch between git worktrees with speed.";
+      enable = lib.mkEnableOption "git-worktree-switcher, switch between git worktrees with speed";
       package = lib.mkPackageOption pkgs "git-worktree-switcher" { };
     };
   };
diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index b9a4bb772df6..2a29234db37b 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -82,7 +82,7 @@ in
 
         package = lib.mkPackageOption pkgs "git-lfs" { };
 
-        enablePureSSHTransfer = lib.mkEnableOption "Enable pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
+        enablePureSSHTransfer = lib.mkEnableOption "pure SSH transfer in server side by adding git-lfs-transfer to environment.systemPackages";
       };
 
       attributes = lib.mkOption {
diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index 9e8073c4d3ae..f972ea2debac 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -38,11 +38,13 @@ let
           ]);
           description = "A list of glob patterns, indicating which paths to expose to the sandbox";
         };
-        options.unsafeFollowSymlinks = lib.mkEnableOption ''
-          Instructs the hook to mount the symlink targets as well, when any of
-          the `paths` contain symlinks. This may not work correctly with glob
-          patterns.
-        '';
+        options.unsafeFollowSymlinks = lib.mkEnableOption "" // {
+          description = ''
+            Instructs the hook to mount the symlink targets as well, when any of
+            the `paths` contain symlinks. This may not work correctly with glob
+            patterns.
+          '';
+        };
         options.safePrefixes = lib.mkOption {
           default = [ builtins.storeDir ];
           type = listOf path;
@@ -93,24 +95,28 @@ in
   meta.maintainers = with lib.maintainers; [ SomeoneSerge ];
   options.programs.nix-required-mounts = {
     enable = lib.mkEnableOption "Expose extra paths to the sandbox depending on derivations' requiredSystemFeatures";
-    presets.nvidia-gpu.enable = lib.mkEnableOption ''
-      Declare the support for derivations that require an Nvidia GPU to be
-      available, e.g. derivations with `requiredSystemFeatures = [ "cuda" ]`.
-      This mounts the corresponding userspace drivers and device nodes in the
-      sandbox, but only for derivations that request these special features.
+    presets.nvidia-gpu.enable = lib.mkEnableOption "" // {
+      description = ''
+        Declare the support for derivations that require an Nvidia GPU to be
+        available, e.g. derivations with `requiredSystemFeatures = [ "cuda" ]`.
+        This mounts the corresponding userspace drivers and device nodes in the
+        sandbox, but only for derivations that request these special features.
 
-      You may extend or override the exposed paths via the
-      `programs.nix-required-mounts.allowedPatterns.nvidia-gpu.paths` option.
-    '';
+        You may extend or override the exposed paths via the
+        `programs.nix-required-mounts.allowedPatterns.nvidia-gpu.paths` option.
+      '';
+    };
 
-    presets.zluda.enable = lib.mkEnableOption ''
-      Same as `programs.nix-required-mounts.presets.nvidia-gpu` but adds paths
-      to the sandbox that are needed for running CUDA applications on top of
-      the ZLUDA translation layer combined with AMD GPUs.
+    presets.zluda.enable = lib.mkEnableOption "" // {
+      description = ''
+        Same as `programs.nix-required-mounts.presets.nvidia-gpu` but adds paths
+        to the sandbox that are needed for running CUDA applications on top of
+        the ZLUDA translation layer combined with AMD GPUs.
 
-      You may extend or override the exposed paths via the
-      `programs.nix-required-mounts.allowedPatterns.zluda.paths` option.
-    '';
+        You may extend or override the exposed paths via the
+        `programs.nix-required-mounts.allowedPatterns.zluda.paths` option.
+      '';
+    };
 
     allowedPatterns =
       with lib.types;
diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
index f1b862f6278e..de308ebf2b24 100644
--- a/nixos/modules/programs/opengamepadui.nix
+++ b/nixos/modules/programs/opengamepadui.nix
@@ -187,13 +187,17 @@ in
       };
     };
 
-    inputplumber.enable = lib.mkEnableOption ''
-      Run InputPlumber service for input management and gamepad configuration.
-    '';
+    inputplumber.enable = lib.mkEnableOption "" // {
+      description = ''
+        Whether to run InputPlumber service for input management and gamepad configuration.
+      '';
+    };
 
-    powerstation.enable = lib.mkEnableOption ''
-      Run PowerStation service for TDP control and performance settings.
-    '';
+    powerstation.enable = lib.mkEnableOption "" // {
+      description = ''
+        Wheter to run PowerStation service for TDP control and performance settings.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
index 782e6da2c2a3..065363c612f7 100644
--- a/nixos/modules/programs/rush.nix
+++ b/nixos/modules/programs/rush.nix
@@ -20,7 +20,7 @@ in
   meta.maintainers = pkgs.rush.meta.maintainers;
 
   options.programs.rush = with lib.types; {
-    enable = lib.mkEnableOption "Restricted User Shell.";
+    enable = lib.mkEnableOption "Restricted User Shell";
 
     package = lib.mkPackageOption pkgs "rush" { } // {
       type = shellPackage;
diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
index b101f4500dea..ea20a6d9bd10 100644
--- a/nixos/modules/programs/solaar.nix
+++ b/nixos/modules/programs/solaar.nix
@@ -18,12 +18,12 @@ let
 in
 {
   options.programs.solaar = {
-    enable = mkEnableOption "Solaar, the open source driver for Logitech devices.";
+    enable = mkEnableOption "Solaar, the open source driver for Logitech devices";
 
     package = mkPackageOption pkgs "solaar" { };
 
     userService = {
-      enable = mkEnableOption "Enable the solaar systemd service for each user.";
+      enable = mkEnableOption "the solaar systemd service for each user";
 
       window = mkOption {
         type = types.enum [
diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
index c2dc646a1f2c..20c841cda3d8 100644
--- a/nixos/modules/programs/wayland/dwl.nix
+++ b/nixos/modules/programs/wayland/dwl.nix
@@ -10,8 +10,8 @@ in
 {
   options.programs.dwl = {
     enable = lib.mkEnableOption ''
-      Dwl is a compact, hackable compositor for Wayland based on wlroots.
-      You can manually launch Dwl by executing "exec dwl" on a TTY.
+      dwl, a compact, hackable compositor for Wayland based on wlroots.
+      You can manually launch Dwl by executing "exec dwl" on a TTY
     '';
 
     package = lib.mkPackageOption pkgs "dwl" {
diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
index 2b341136c583..37a401c367d4 100644
--- a/nixos/modules/programs/wayland/pinnacle.nix
+++ b/nixos/modules/programs/wayland/pinnacle.nix
@@ -17,10 +17,12 @@ in
       extraDescription = "package containing the pinnacle server binary";
     };
     xdg-portals.enable = mkEnableOption "enable xdg-portals for pinnacle";
-    withUWSM = mkEnableOption ''
-      manage the pinnacle session with [UWSM](https://github.com/Vladimir-csp/uwsm) instead
-      of independent systemd services and targets.
-    '';
+    withUWSM = mkEnableOption "" // {
+      description = ''
+        Whether to manage the pinnacle session with [UWSM](https://github.com/Vladimir-csp/uwsm) instead
+        of independent systemd services and targets.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable (
diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
index 61322cf3fce5..b18a027ee56c 100644
--- a/nixos/modules/programs/ydotool.nix
+++ b/nixos/modules/programs/ydotool.nix
@@ -15,7 +15,7 @@ in
   options.programs.ydotool = {
     enable = lib.mkEnableOption ''
       ydotoold system service and {command}`ydotool` for members of
-      {option}`programs.ydotool.group`.
+      {option}`programs.ydotool.group`
     '';
     group = lib.mkOption {
       type = lib.types.str;
diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
index 478fae3db67d..d43a45b19819 100644
--- a/nixos/modules/security/run0.nix
+++ b/nixos/modules/security/run0.nix
@@ -37,7 +37,9 @@ in
       '';
     };
 
-    sudo-shim.enable = mkEnableOption "make {command}`sudo` an alias to {command}`run0`.";
+    sudo-shim.enable = mkEnableOption "" // {
+      description = "make {command}`sudo` an alias to {command}`run0`";
+    };
     sudo-shim.package = mkPackageOption pkgs "run0-sudo-shim" { };
   };
 
diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index b000df971563..193b7757bd6d 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -697,7 +697,7 @@ let
             graceful node shutdowns where the kubelet attempts to detect
             node system shutdown and terminates pods running on the node. See the
             [documentation](https://kubernetes.io/docs/concepts/cluster-administration/node-shutdown/#graceful-node-shutdown)
-            for further information.
+            for further information
           '';
 
           shutdownGracePeriod = lib.mkOption {
diff --git a/nixos/modules/services/development/vsmartcard-vpcd.nix b/nixos/modules/services/development/vsmartcard-vpcd.nix
index c1ce972b998e..250d78f40c30 100644
--- a/nixos/modules/services/development/vsmartcard-vpcd.nix
+++ b/nixos/modules/services/development/vsmartcard-vpcd.nix
@@ -13,7 +13,7 @@ in
 {
 
   options.services.vsmartcard-vpcd = {
-    enable = lib.mkEnableOption "Virtual smart card driver.";
+    enable = lib.mkEnableOption "the virtual smart card driver";
 
     port = lib.mkOption {
       type = lib.types.port;
diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
index 7e8f169f3659..7fb82a555082 100644
--- a/nixos/modules/services/display-managers/phrog.nix
+++ b/nixos/modules/services/display-managers/phrog.nix
@@ -49,14 +49,13 @@ in
     };
 
     osk = {
-      enable =
-        lib.mkEnableOption ''
-          Start an on-screen keyboard next to the greeter. Without it there is
+      enable = lib.mkEnableOption "" // {
+        description = ''
+          Whether to start an on-screen keyboard next to the greeter. Without it there is
           no way to type a password on a device with no hardware keyboard.
-        ''
-        // {
-          default = true;
-        };
+        '';
+        default = true;
+      };
 
       package = lib.mkPackageOption pkgs "squeekboard" { } // {
         description = "Package providing the OSK binary.";
diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
index e7300803efe6..44ca6ca5582b 100644
--- a/nixos/modules/services/hardware/bitbox-bridge.nix
+++ b/nixos/modules/services/hardware/bitbox-bridge.nix
@@ -10,7 +10,7 @@ in
 {
   options = {
     services.bitbox-bridge = {
-      enable = lib.mkEnableOption "Bitbox bridge daemon, for use with Bitbox hardware wallets.";
+      enable = lib.mkEnableOption "Bitbox bridge daemon, for use with Bitbox hardware wallets";
 
       package = lib.mkPackageOption pkgs "bitbox-bridge" { };
 
diff --git a/nixos/modules/services/hardware/ddccontrol.nix b/nixos/modules/services/hardware/ddccontrol.nix
index 36070bb92477..92cb1f61c65c 100644
--- a/nixos/modules/services/hardware/ddccontrol.nix
+++ b/nixos/modules/services/hardware/ddccontrol.nix
@@ -20,7 +20,7 @@ in
         ddccontrol for controlling displays.
 
         This [enables `hardware.i2c`](#opt-hardware.i2c.enable), so note to add
-        yourself to [`hardware.i2c.group`](#opt-hardware.i2c.group).
+        yourself to [`hardware.i2c.group`](#opt-hardware.i2c.group)
       '';
       package =
         lib.mkPackageOption pkgs
diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index ee18180e5a65..4aa5ee154c9a 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -91,7 +91,7 @@ in
 
   options = {
     services.postsrsd = {
-      enable = mkEnableOption "the postsrsd SRS server for Postfix.";
+      enable = mkEnableOption "the postsrsd SRS server for Postfix";
 
       package = mkPackageOption pkgs "postsrsd" { };
 
diff --git a/nixos/modules/services/misc/conman.nix b/nixos/modules/services/misc/conman.nix
index 8d00b0353d6d..578fdea62ef5 100644
--- a/nixos/modules/services/misc/conman.nix
+++ b/nixos/modules/services/misc/conman.nix
@@ -9,9 +9,9 @@
   options = {
     services.conman = {
       enable = lib.mkEnableOption ''
-        Enable the conman Console manager.
+        the conman Console manager.
 
-        Either `configFile` or `config` must be specified.
+        Either `configFile` or `config` must be specified
       '';
       package = lib.mkPackageOption pkgs "conman" { };
 
diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
index 48d7a326d3ac..887763dfffdd 100644
--- a/nixos/modules/services/misc/omnom.nix
+++ b/nixos/modules/services/misc/omnom.nix
@@ -118,8 +118,12 @@ in
               };
             };
             smtp = {
-              tls = lib.mkEnableOption "Whether TLS encryption should be used.";
-              tls_allow_insecure = lib.mkEnableOption "Whether to allow insecure TLS.";
+              tls = lib.mkEnableOption "" // {
+                description = "Whether TLS encryption should be used.";
+              };
+              tls_allow_insecure = lib.mkEnableOption "" // {
+                description = "Whether to allow insecure TLS.";
+              };
               host = lib.mkOption {
                 type = lib.types.str;
                 default = "";
diff --git a/nixos/modules/services/misc/spoolman.nix b/nixos/modules/services/misc/spoolman.nix
index 3e871239c955..4e6bd8b166b2 100644
--- a/nixos/modules/services/misc/spoolman.nix
+++ b/nixos/modules/services/misc/spoolman.nix
@@ -11,7 +11,7 @@ in
 
   options.services.spoolman = {
 
-    enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system.";
+    enable = lib.mkEnableOption "Spoolman, a filament spool inventory management system";
 
     environment = lib.mkOption {
       type = lib.types.attrs;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
index 6029a9a4bf1c..882faa85a9fb 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/mqtt.nix
@@ -23,7 +23,9 @@ in
   port = 9000;
   extraOpts = {
     package = mkPackageOption pkgs "mqtt-exporter" { };
-    keepFullTopic = mkEnableOption "Keep entire topic instead of the first two elements only. Usecase: Shelly 3EM";
+    keepFullTopic = mkEnableOption "" // {
+      description = "Keep entire topic instead of the first two elements only. Usecase: Shelly 3EM";
+    };
     logLevel = mkOption {
       type = types.enum [
         "CRITICAL"
@@ -36,7 +38,9 @@ in
       example = "DEBUG";
       description = "Logging level";
     };
-    logMqttMessage = mkEnableOption "Log MQTT original message, only if `LOG_LEVEL` is set to DEBUG.";
+    logMqttMessage = mkEnableOption "" // {
+      description = "Log MQTT original message, only if `LOG_LEVEL` is set to DEBUG.";
+    };
     mqttIgnoredTopics = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -69,13 +73,17 @@ in
       example = "mqttexporter";
       description = "Username which should be used to authenticate against the MQTT broker.";
     };
-    mqttV5Protocol = mkEnableOption "Force to use MQTT protocol v5 instead of 3.1.1.";
+    mqttV5Protocol = mkEnableOption "" // {
+      description = "Force to use MQTT protocol v5 instead of 3.1.1.";
+    };
     mqttClientId = mkOption {
       type = types.nullOr types.str;
       default = null;
       description = "Set client ID manually for MQTT connection";
     };
-    mqttExposeClientId = mkEnableOption "Expose the client ID as a label in Prometheus metrics.";
+    mqttExposeClientId = mkEnableOption "" // {
+      description = "Expose the client ID as a label in Prometheus metrics.";
+    };
     prometheusPrefix = mkOption {
       type = types.str;
       default = "mqtt_";
@@ -86,7 +94,9 @@ in
       default = "topic";
       description = "Define the Prometheus label for the topic.";
     };
-    zigbee2MqttAvailability = mkEnableOption "Normalize sensor name for device availability metric added by Zigbee2MQTT.";
+    zigbee2MqttAvailability = mkEnableOption "" // {
+      description = "Normalize sensor name for device availability metric added by Zigbee2MQTT.";
+    };
     zwaveTopicPrefix = mkOption {
       type = types.str;
       default = "zwave/";
diff --git a/nixos/modules/services/monitoring/thanos.nix b/nixos/modules/services/monitoring/thanos.nix
index 550e00040817..db93fbdfaf82 100644
--- a/nixos/modules/services/monitoring/thanos.nix
+++ b/nixos/modules/services/monitoring/thanos.nix
@@ -774,8 +774,7 @@ in
     };
 
     query-frontend = paramsToOptions params.query-frontend // {
-      enable = mkEnableOption "the Thanos query frontend implements a service deployed in front of queriers to
-          improve query parallelization and caching.";
+      enable = mkEnableOption "the Thanos query frontend implements a service deployed in front of queriers to improve query parallelization and caching";
       arguments = mkArgumentsOption "query-frontend";
     };
 
diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
index 52634b2aaf28..6c070cbf1ead 100644
--- a/nixos/modules/services/network-filesystems/moosefs.nix
+++ b/nixos/modules/services/network-filesystems/moosefs.nix
@@ -204,9 +204,9 @@ in
 
       cgiserver = {
         enable = lib.mkEnableOption ''
-          MooseFS GUI server (mfsgui) for web interface.
+          the MooseFS GUI server (mfsgui) for web interface.
           Warning: The GUI server interface should be properly secured from unauthorized access,
-          as it provides full control over your MooseFS installation.
+          as it provides full control over your MooseFS installation
         '';
 
         openFirewall = lib.mkOption {
diff --git a/nixos/modules/services/networking/ax25/axports.nix b/nixos/modules/services/networking/ax25/axports.nix
index b0cf7aeb6ddc..98928a2926f1 100644
--- a/nixos/modules/services/networking/ax25/axports.nix
+++ b/nixos/modules/services/networking/ax25/axports.nix
@@ -38,7 +38,7 @@ let
   axportsOpts = {
 
     options = {
-      enable = mkEnableOption "Enables the axport interface";
+      enable = mkEnableOption "the axport interface";
 
       package = mkPackageOption pkgs "ax25-tools" { };
 
diff --git a/nixos/modules/services/networking/easytier.nix b/nixos/modules/services/networking/easytier.nix
index 93325da2b18a..e761184cd596 100644
--- a/nixos/modules/services/networking/easytier.nix
+++ b/nixos/modules/services/networking/easytier.nix
@@ -197,10 +197,12 @@ in
 
     package = mkPackageOption pkgs "easytier" { };
 
-    allowSystemForward = mkEnableOption ''
-      Allow the system to forward packets from easytier. Useful when
-      `proxy_forward_by_system` enabled.
-    '';
+    allowSystemForward = mkEnableOption "" // {
+      description = ''
+        Whether to allow the system to forward packets from easytier. Useful when
+        `proxy_forward_by_system` enabled.
+      '';
+    };
 
     instances = mkOption {
       description = ''
diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
index fa259b1aef70..aa3a8743edea 100644
--- a/nixos/modules/services/networking/headplane.nix
+++ b/nixos/modules/services/networking/headplane.nix
@@ -264,9 +264,9 @@ in
             };
 
             config_strict = mkEnableOption ''
-              Headplane internally validates the Headscale configuration
+              Headplane internally validating the Headscale configuration
               to ensure that it changes the configuration in a safe way.
-              Disabled by default because it clashes with how the Headplane works in NixOS.
+              Disabled by default because it clashes with how the Headplane works in NixOS
             '';
 
             dns_records_path = mkOption {
diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
index a4694463dfae..defe6cffdc87 100644
--- a/nixos/modules/services/networking/libreqos.nix
+++ b/nixos/modules/services/networking/libreqos.nix
@@ -22,10 +22,12 @@ in
 
     package = lib.mkPackageOption pkgs "libreqos" { };
 
-    openFirewall = lib.mkEnableOption ''
-      Whether to open the web UI port in the firewall.
-      See {option}`services.libreqos.settings.webserver_listen`.
-    '';
+    openFirewall = lib.mkEnableOption "" // {
+      description = ''
+        Whether to open the web UI port in the firewall.
+        See {option}`services.libreqos.settings.webserver_listen`.
+      '';
+    };
 
     settings = lib.mkOption {
       type = lib.types.submodule {
diff --git a/nixos/modules/services/networking/lxmd.nix b/nixos/modules/services/networking/lxmd.nix
index 017bba146c20..876843ec15fa 100644
--- a/nixos/modules/services/networking/lxmd.nix
+++ b/nixos/modules/services/networking/lxmd.nix
@@ -11,7 +11,7 @@ in
 {
   options = {
     services.lxmd = {
-      enable = lib.mkEnableOption "Enable Reticulum Network Lightweight Extensible Message Format Daemon (lxmd)";
+      enable = lib.mkEnableOption "Reticulum Network Lightweight Extensible Message Format Daemon (lxmd)";
 
       package = lib.mkPackageOption pkgs "lxmf" { };
       packageBinaryName = lib.mkOption {
diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 97948f27ab5c..9f1164764681 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -204,13 +204,13 @@ in
           '';
         };
 
-        samples = lib.mkEnableOption "Enable printing the analytics samples to stdout. This is useful for debugging and verification purposes only.";
+        samples = lib.mkEnableOption "printing the analytics samples to stdout. This is useful for debugging and verification purposes only";
       };
 
       package = lib.mkPackageOption pkgs "ncps" { };
 
       openTelemetry = {
-        enable = lib.mkEnableOption "Enable OpenTelemetry logs, metrics, and tracing";
+        enable = lib.mkEnableOption "OpenTelemetry logs, metrics, and tracing";
 
         grpcURL = lib.mkOption {
           type = lib.types.nullOr lib.types.str;
@@ -223,7 +223,7 @@ in
         };
       };
 
-      prometheus.enable = lib.mkEnableOption "Enable Prometheus metrics endpoint at /metrics";
+      prometheus.enable = lib.mkEnableOption "Prometheus metrics endpoint at /metrics";
 
       logLevel = lib.mkOption {
         type = lib.types.enum logLevels;
@@ -236,15 +236,19 @@ in
       };
 
       cache = {
-        allowDeleteVerb = lib.mkEnableOption ''
-          Whether to allow the DELETE verb to delete narinfo and nar files from
-          the cache.
-        '';
+        allowDeleteVerb = lib.mkEnableOption "" // {
+          description = ''
+            Whether to allow the DELETE verb to delete narinfo and nar files from
+            the cache.
+          '';
+        };
 
-        allowPutVerb = lib.mkEnableOption ''
-          Whether to allow the PUT verb to push narinfo and nar files directly
-          to the cache.
-        '';
+        allowPutVerb = lib.mkEnableOption "" // {
+          description = ''
+            Whether to allow the PUT verb to push narinfo and nar files directly
+            to the cache.
+          '';
+        };
 
         requireTrustedSignature = lib.mkEnableOption ''
           rejecting narinfos uploaded via PUT that do not carry a signature
@@ -275,9 +279,7 @@ in
         };
 
         cdc = {
-          enabled = lib.mkEnableOption ''
-            Whether to enable Content-Defined Chunking (CDC) for deduplication (experimental).
-          '';
+          enabled = lib.mkEnableOption "Content-Defined Chunking (CDC) for deduplication (experimental)";
 
           min = lib.mkOption {
             type = lib.types.ints.u32;
diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
index a4ab0f901f55..be69b6fc4705 100644
--- a/nixos/modules/services/networking/netplan.nix
+++ b/nixos/modules/services/networking/netplan.nix
@@ -13,7 +13,7 @@ in
 {
   options = {
     networking.netplan = {
-      enable = lib.mkEnableOption "Whether to enable the netplan-configure service at boot";
+      enable = lib.mkEnableOption "the netplan-configure service at boot";
       package = lib.mkPackageOption pkgs "netplan" { };
       configFiles = lib.mkOption {
         type = lib.types.attrsOf lib.types.str;
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index e0fae6562fd1..141e163783ab 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -43,7 +43,7 @@ let
 in
 {
   options.services.nordvpn = {
-    enable = lib.mkEnableOption "Enable NordVPN";
+    enable = lib.mkEnableOption "NordVPN";
     package = lib.mkPackageOption pkgs "nordvpn" { };
     user = lib.mkOption {
       type = lib.types.str;
diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
index 683baa1266e4..f6f2488311e6 100644
--- a/nixos/modules/services/networking/omada.nix
+++ b/nixos/modules/services/networking/omada.nix
@@ -12,7 +12,7 @@ in
 {
   options = {
     services.omada = {
-      enable = lib.mkEnableOption "Enable the Omada Software Controller service.";
+      enable = lib.mkEnableOption "the Omada Software Controller service";
 
       package = lib.mkPackageOption pkgs "omada-software-controller" { };
 
diff --git a/nixos/modules/services/networking/rnsd.nix b/nixos/modules/services/networking/rnsd.nix
index 113047e79c2e..da63bfab132a 100644
--- a/nixos/modules/services/networking/rnsd.nix
+++ b/nixos/modules/services/networking/rnsd.nix
@@ -11,7 +11,7 @@ in
 {
   options = {
     services.rnsd = {
-      enable = lib.mkEnableOption "Enable Reticulum Network Stack Daemon (rnsd)";
+      enable = lib.mkEnableOption "Reticulum Network Stack Daemon (rnsd)";
 
       package = lib.mkPackageOption pkgs "rns" { };
       packageBinaryName = lib.mkOption {
diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index d46aef2f32e5..17cff62e9285 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -43,7 +43,7 @@ in
   ];
 
   options.services.thelounge = {
-    enable = mkEnableOption "The Lounge web IRC client";
+    enable = mkEnableOption "the Lounge web IRC client";
 
     package = mkPackageOption pkgs "thelounge" { };
 
diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
index 8d20b37eeea8..b4d65aa76a38 100644
--- a/nixos/modules/services/networking/wstunnel.nix
+++ b/nixos/modules/services/networking/wstunnel.nix
@@ -239,7 +239,9 @@ let
           example = "https://wstunnel.server.com:8443";
         };
 
-        addNetBind = lib.mkEnableOption "Whether add CAP_NET_BIND_SERVICE to the tunnel service, this should be enabled if you want to bind port < 1024";
+        addNetBind = lib.mkEnableOption "" // {
+          description = "Whether to add CAP_NET_BIND_SERVICE to the tunnel service, this should be enabled if you want to bind port < 1024";
+        };
 
         settings = lib.mkOption {
           type = lib.types.submodule {
diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 53e602670b9f..3e742972558b 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -21,7 +21,7 @@ let
 in
 {
   options.services.zapret = {
-    enable = lib.mkEnableOption "the Zapret DPI bypass service.";
+    enable = lib.mkEnableOption "the Zapret DPI bypass service";
     package = lib.mkPackageOption pkgs "zapret" { };
     params = lib.mkOption {
       default = [ ];
diff --git a/nixos/modules/services/networking/zenohd.nix b/nixos/modules/services/networking/zenohd.nix
index 8e86635154d3..5879074da3c1 100644
--- a/nixos/modules/services/networking/zenohd.nix
+++ b/nixos/modules/services/networking/zenohd.nix
@@ -21,7 +21,7 @@ in
 {
   options = {
     services.zenohd = {
-      enable = lib.mkEnableOption "Zenoh daemon.";
+      enable = lib.mkEnableOption "Zenoh daemon";
 
       package = mkPackageOption pkgs "zenoh" { };
 
diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
index 17b9826da813..442614274a95 100644
--- a/nixos/modules/services/security/tinyauth.nix
+++ b/nixos/modules/services/security/tinyauth.nix
@@ -152,7 +152,7 @@ in
 
     enableUnixSocket = mkEnableOption (
       "a UNIX domain socket at `/run/tinyauth/tinyauth.sock`"
-      + " instead of listening on an IP address and port."
+      + " instead of listening on an IP address and port"
     );
   };
 
diff --git a/nixos/modules/services/torrent/qbit-manage.nix b/nixos/modules/services/torrent/qbit-manage.nix
index 8e42477f2cac..1dc634d50e33 100644
--- a/nixos/modules/services/torrent/qbit-manage.nix
+++ b/nixos/modules/services/torrent/qbit-manage.nix
@@ -261,7 +261,7 @@ in
       default = { };
       type = submodule {
         options = {
-          enable = mkEnableOption "Enable the web server.";
+          enable = mkEnableOption "the web server";
 
           port = mkOption {
             type = port;
@@ -281,7 +281,9 @@ in
             description = "Base URL path for the web UI (e.g., '/qbit-manage').";
           };
 
-          openFirewall = mkEnableOption "Open the firewall for webUI.";
+          openFirewall = mkEnableOption "" // {
+            description = "Whether to open the firewall for the webUI.";
+          };
         };
       };
     };
diff --git a/nixos/modules/services/video/broadcast-box.nix b/nixos/modules/services/video/broadcast-box.nix
index 2038ca02ea37..df4734966eb4 100644
--- a/nixos/modules/services/video/broadcast-box.nix
+++ b/nixos/modules/services/video/broadcast-box.nix
@@ -68,13 +68,13 @@ in
 
       openFirewall = mkEnableOption ''
         opening the HTTP server port and, if enabled, the HTTPS redirect server
-        port in the firewall.
+        port in the firewall
       '';
     };
 
     openFirewall = mkEnableOption ''
       opening WebRTC traffic ports in the firewall. Randomly selected ports
-      will not be opened.
+      will not be opened
     '';
 
     settings = mkOption {
diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 916c96a4a832..25ce322590a3 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -55,7 +55,7 @@ let
 in
 {
   options.services.bulwark = {
-    enable = mkEnableOption "Bulwark, a modern, self-hosted webmail client for Stalwart Mail Server.";
+    enable = mkEnableOption "Bulwark, a modern, self-hosted webmail client for Stalwart Mail Server";
     package = mkPackageOption pkgs "bulwark" { };
 
     hostname = mkOption {
diff --git a/nixos/modules/services/web-apps/dashy.nix b/nixos/modules/services/web-apps/dashy.nix
index 47bcab976e6d..3aca8764f768 100644
--- a/nixos/modules/services/web-apps/dashy.nix
+++ b/nixos/modules/services/web-apps/dashy.nix
@@ -24,7 +24,7 @@ in
       Writing config changes to disk through the UI, triggering a rebuild through the UI and application status checks are
       unavailable without the node server; Everything else will work fine.
 
-      See the deployment docs for [building from source](https://dashy.to/docs/deployment#build-from-source), [hosting with a CDN](https://dashy.to/docs/deployment#hosting-with-cdn) and [CDN cloud deploy](https://dashy.to/docs/deployment#cdn--cloud-deploy) for more information.
+      See the deployment docs for [building from source](https://dashy.to/docs/deployment#build-from-source), [hosting with a CDN](https://dashy.to/docs/deployment#hosting-with-cdn) and [CDN cloud deploy](https://dashy.to/docs/deployment#cdn--cloud-deploy) for more information
     '';
 
     virtualHost = {
diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
index fa8184f07129..c70480081021 100644
--- a/nixos/modules/services/web-apps/ente.nix
+++ b/nixos/modules/services/web-apps/ente.nix
@@ -105,7 +105,7 @@ in
         description = "The domain under which the api will be served.";
       };
 
-      enableLocalDB = mkEnableOption "the automatic creation of a local postgres database for museum.";
+      enableLocalDB = mkEnableOption "the automatic creation of a local postgres database for museum";
 
       settings = mkOption {
         description = ''
diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
index 63e4ec11cf2c..34ada77e7c45 100644
--- a/nixos/modules/services/web-apps/grimmory.nix
+++ b/nixos/modules/services/web-apps/grimmory.nix
@@ -20,7 +20,7 @@ let
 in
 {
   options.services.grimmory = {
-    enable = mkEnableOption "Whether to enable Grimmory Server.";
+    enable = mkEnableOption "Grimmory Server";
 
     package = mkPackageOption pkgs "grimmory" { };
 
diff --git a/nixos/modules/services/web-apps/homer.nix b/nixos/modules/services/web-apps/homer.nix
index a89f51dd832d..ada67173f9b5 100644
--- a/nixos/modules/services/web-apps/homer.nix
+++ b/nixos/modules/services/web-apps/homer.nix
@@ -12,7 +12,7 @@ in
 {
   options.services.homer = {
     enable = lib.mkEnableOption ''
-      A dead simple static HOMepage for your servER to keep your services on hand, from a simple yaml configuration file.
+      a dead simple static HOMepage for your servER to keep your services on hand, from a simple yaml configuration file
     '';
 
     virtualHost = {
diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 7d6589fa7bac..969e31c1a887 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -26,7 +26,7 @@ in
 {
   options = {
     services.karakeep = {
-      enable = lib.mkEnableOption "Enable the Karakeep service";
+      enable = lib.mkEnableOption "the Karakeep service";
       package = lib.mkPackageOption pkgs "karakeep" { };
 
       extraEnvironment = lib.mkOption {
diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index d485c4926017..59cf777df6ea 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -165,7 +165,7 @@ in
     };
 
     database = {
-      createLocally = mkEnableOption "the automatic creation of the database for Linkwarden." // {
+      createLocally = mkEnableOption "the automatic creation of the database for Linkwarden" // {
         default = true;
       };
       name = mkOption {
diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index 83d9bbdc04e9..274841a30436 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -51,9 +51,11 @@ in
         default = 41678;
         example = 21035;
       };
-      openFirewall = mkEnableOption ''
-        Opens the specified port in the firewall.
-      '';
+      openFirewall = mkEnableOption "" // {
+        description = ''
+          Opens the specified port in the firewall
+        '';
+      };
     };
   };
 
diff --git a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
index 8f1d293fdd73..73cc8f03d0af 100644
--- a/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
+++ b/nixos/modules/services/web-apps/nextjs-ollama-llm-ui.nix
@@ -22,7 +22,7 @@ in
 
         Required: You need the Ollama backend service running by having
         "services.nextjs-ollama-llm-ui.ollamaUrl" point to the correct url.
-        You can host such a backend service with NixOS through "services.ollama".
+        You can host such a backend service with NixOS through "services.ollama"
       '';
       package = lib.mkPackageOption pkgs "nextjs-ollama-llm-ui" { };
 
diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
index 19b71dd92f02..b7ec5db75f05 100644
--- a/nixos/modules/services/web-apps/oncall.nix
+++ b/nixos/modules/services/web-apps/oncall.nix
@@ -18,8 +18,10 @@ in
 
     package = lib.mkPackageOption pkgs "oncall" { };
 
-    database.createLocally = lib.mkEnableOption "Create the database and database user locally." // {
+    database.createLocally = lib.mkOption {
+      type = lib.types.bool;
       default = true;
+      description = "Create the database and database user locally.";
     };
 
     settings = lib.mkOption {
diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
index 52dba06ec9fd..9f6094277433 100644
--- a/nixos/modules/services/web-apps/onlyoffice.nix
+++ b/nixos/modules/services/web-apps/onlyoffice.nix
@@ -106,7 +106,7 @@ in
       description = "The Rabbitmq in amqp URI style OnlyOffice should connect to.";
     };
 
-    wopi = lib.mkEnableOption "Enable WOPI support";
+    wopi = lib.mkEnableOption "WOPI support";
 
     loglevel = lib.mkOption {
       type = lib.types.str;
diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
index 57cedf9a8be7..b45a11afc909 100644
--- a/nixos/modules/services/web-apps/privatebin.nix
+++ b/nixos/modules/services/web-apps/privatebin.nix
@@ -40,8 +40,7 @@ in
 
   options.services.privatebin = {
 
-    enable = lib.mkEnableOption "Privatebin: A minimalist, open source online
-      pastebin where the server has zero knowledge of pasted data.";
+    enable = lib.mkEnableOption "Privatebin: A minimalist, open source online pastebin where the server has zero knowledge of pasted data";
 
     user = lib.mkOption {
       type = lib.types.str;
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index e4e1c65d0932..46d0c0e7be30 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -450,8 +450,8 @@ in
         type = types.bool;
         default = true;
       };
-      mutablePlugins = mkEnableOption "Whether plugins/themes can be installed, updated, uninstalled manually.";
-      mutableScrapers = mkEnableOption "Whether scrapers can be installed, updated, uninstalled manually.";
+      mutablePlugins = mkEnableOption "that plugins/themes can be installed, updated, uninstalled manually";
+      mutableScrapers = mkEnableOption "that scrapers can be installed, updated, uninstalled manually";
       plugins = pluginType "plugins";
       scrapers = pluginType "scrapers";
 
diff --git a/nixos/modules/services/web-apps/strichliste.nix b/nixos/modules/services/web-apps/strichliste.nix
index 6ea430f3b2aa..b1565c4c49fd 100644
--- a/nixos/modules/services/web-apps/strichliste.nix
+++ b/nixos/modules/services/web-apps/strichliste.nix
@@ -34,7 +34,7 @@ in
   meta.buildDocsInSandbox = false;
 
   options.services.strichliste = {
-    enable = mkEnableOption "strichliste, a web based tally sheet.";
+    enable = mkEnableOption "strichliste, a web based tally sheet";
 
     packages = {
       backend = mkPackageOption pkgs "strichliste" { };
diff --git a/nixos/modules/services/web-apps/websurfx.nix b/nixos/modules/services/web-apps/websurfx.nix
index fc43c8d33e8d..d5d72d6d6e3f 100644
--- a/nixos/modules/services/web-apps/websurfx.nix
+++ b/nixos/modules/services/web-apps/websurfx.nix
@@ -15,7 +15,9 @@ in
     services.websurfx = {
       enable = lib.mkEnableOption "Websurfx, a metasearch engine";
       package = lib.mkPackageOption pkgs "websurfx" { };
-      openFirewall = lib.mkEnableOption "Whether to open the used port in the firewall";
+      openFirewall = lib.mkEnableOption "" // {
+        description = "Whether to open the used port in the firewall";
+      };
       settings = lib.mkOption {
         type = lib.types.submodule {
           freeformType = settingsFormat.type;
diff --git a/nixos/modules/services/web-servers/send.nix b/nixos/modules/services/web-servers/send.nix
index 7b037ae11c92..3e640983eece 100644
--- a/nixos/modules/services/web-servers/send.nix
+++ b/nixos/modules/services/web-servers/send.nix
@@ -11,7 +11,7 @@ in
 {
   options = {
     services.send = {
-      enable = lib.mkEnableOption "Send, a file sharing web sevice for ffsend.";
+      enable = lib.mkEnableOption "Send, a file sharing web sevice for ffsend";
 
       package = lib.mkPackageOption pkgs "send" { };
 
diff --git a/nixos/modules/system/activation/nixos-init.nix b/nixos/modules/system/activation/nixos-init.nix
index 1838b4330d07..5c5a99807e22 100644
--- a/nixos/modules/system/activation/nixos-init.nix
+++ b/nixos/modules/system/activation/nixos-init.nix
@@ -14,7 +14,7 @@ in
       nixos-init, a system for bashless initialization.
 
       This doesn't use any `activationScripts`. Anything set in these options is
-      a no-op here.
+      a no-op here
     '';
 
     package = lib.mkPackageOption pkgs "nixos-init" { };
diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
index bd40fb9e2cf4..6f669c0cb3ad 100644
--- a/nixos/modules/system/boot/tzpfms.nix
+++ b/nixos/modules/system/boot/tzpfms.nix
@@ -111,7 +111,7 @@ in
     boot.zfs.tzpfms = {
       enable = lib.mkEnableOption ''
         TPM-backed ZFS encryption using tzpfms.
-        Supports both TPM 2.0 & TPM 1.x.
+        Supports both TPM 2.0 & TPM 1.x
       '';
 
       package = lib.mkPackageOption pkgs "tzpfms" { };
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index e66f6ad87bd2..69a3c9d34dd4 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -189,7 +189,7 @@ in
         {command}`incus` command line tool, among others.
         Users in the "incus" group can also interact with
         the daemon, but with lower permissions
-        (i.e. administrative operations are forbidden).
+        (i.e. administrative operations are forbidden)
       '';
 
       package = lib.mkPackageOption pkgs "incus-lts" { };
@@ -273,7 +273,7 @@ in
 
       socketActivation = lib.mkEnableOption ''
         socket-activation for starting incus.service. Enabling this option
-        will stop incus.service from starting automatically on boot.
+        will stop incus.service from starting automatically on boot
       '';
 
       startTimeout = lib.mkOption {
diff --git a/nixos/tests/incus/incus-tests-module.nix b/nixos/tests/incus/incus-tests-module.nix
index a9b6e8d5128a..a9a5f352ac46 100644
--- a/nixos/tests/incus/incus-tests-module.nix
+++ b/nixos/tests/incus/incus-tests-module.nix
@@ -64,7 +64,7 @@ in
 
               copyChannel = lib.mkEnableOption ''
                 copy channel in test image. disabled by default as it forces image
-                rebuilds excessively. enable to validate channel things.
+                rebuilds excessively. enable to validate channel things
               '';
 
               testScript = lib.mkOption {
diff --git a/pkgs/by-name/lo/local-ai/module.nix b/pkgs/by-name/lo/local-ai/module.nix
index cd82ee7406f2..12e8265d0f4d 100644
--- a/pkgs/by-name/lo/local-ai/module.nix
+++ b/pkgs/by-name/lo/local-ai/module.nix
@@ -10,7 +10,7 @@ let
 in
 {
   options.services.local-ai = {
-    enable = lib.mkEnableOption "Enable service";
+    enable = lib.mkEnableOption "local-ai";
 
     package = lib.mkPackageOption pkgs "local-ai" { };
 
