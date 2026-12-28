From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/walinuxagent: rename from waagent
Date: Mon, 28 Dec 2026 15:41:15 +0000
Message-ID: <608544.patch.4e09f2aca167@nixpkgs.nixlore.dev>
In-Reply-To: <608544@nixpkgs.nixlore.dev>
References: <608544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608544/commits/4e09f2aca1677e9d8b0a87fca253e831270049d1
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Oh My Pi (Claude Opus 5.6)
---
 .../manual/release-notes/rl-2505.section.md   |   2 +-
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/virtualisation/azure-agent.nix  |   8 +-
 nixos/modules/virtualisation/azure-common.nix |   2 +-
 nixos/modules/virtualisation/waagent.nix      | 382 -----------------
 nixos/modules/virtualisation/walinuxagent.nix | 393 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/waagent.nix                       |  70 ----
 nixos/tests/walinuxagent.nix                  |  70 ++++
 pkgs/by-name/wa/walinuxagent/package.nix      |   2 +-
 11 files changed, 474 insertions(+), 461 deletions(-)
 delete mode 100644 nixos/modules/virtualisation/waagent.nix
 create mode 100644 nixos/modules/virtualisation/walinuxagent.nix
 delete mode 100644 nixos/tests/waagent.nix
 create mode 100644 nixos/tests/walinuxagent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 2a063c5b4a9c..e828602307fb 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -135,7 +135,7 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [matrix-alertmanager](https://github.com/jaywink/matrix-alertmanager), a bot to receive Alertmanager webhook events and forward them to chosen Matrix rooms. Available as [services.matrix-alertmanager](#opt-services.matrix-alertmanager.enable).
 
-- [waagent](https://github.com/Azure/WALinuxAgent), the Microsoft Azure Linux Agent (waagent) manages Linux provisioning and VM interaction with the Azure Fabric Controller. Available with [services.waagent](#opt-services.waagent.enable).
+- [waagent](https://github.com/Azure/WALinuxAgent), the Microsoft Azure Linux Agent (waagent) manages Linux provisioning and VM interaction with the Azure Fabric Controller. Available with `services.waagent`.
 
 - [nfc-nci](https://github.com/StarGate01/ifdnfc-nci), an alternative NFC stack and PC/SC driver for the NXP PN54x chipset, commonly found in Lenovo systems as NXP1001 (NPC300). Available as [hardware.nfc-nci](#opt-hardware.nfc-nci.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7fa59c511a97..00c88435e8d2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -138,6 +138,8 @@
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
+- `services.waagent` has been renamed to [`services.walinuxagent`](#opt-services.walinuxagent.enable), and the `waagent` package to `walinuxagent`. The old names remain as aliases. The `waagent` command, `waagent.service` and {file}`/etc/waagent.conf` keep their names.
+
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
 
 - The new option {option}`boot.loader.limine.installDeviceTree` passes the devicetree blob set by {option}`hardware.deviceTree.name` to Linux, like {option}`boot.loader.systemd-boot.installDeviceTree`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..f7d863507b08 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2149,7 +2149,7 @@
   ./virtualisation/virtualbox-host.nix
   ./virtualisation/vmware-guest.nix
   ./virtualisation/vmware-host.nix
-  ./virtualisation/waagent.nix
+  ./virtualisation/walinuxagent.nix
   ./virtualisation/waydroid.nix
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/xen-dom0.nix
diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
index b64900bdd2e0..a5dd999024d0 100644
--- a/nixos/modules/virtualisation/azure-agent.nix
+++ b/nixos/modules/virtualisation/azure-agent.nix
@@ -4,7 +4,7 @@ with lib;
 warn
   ''
     `virtualisation.azure.agent` provided by `azure-agent.nix` module has been replaced
-    by `services.waagent` options, and will be removed in a future release.
+    by `services.walinuxagent` options, and will be removed in a future release.
   ''
   {
 
@@ -18,7 +18,7 @@ warn
         ]
         [
           "services"
-          "waagent"
+          "walinuxagent"
           "enable"
         ]
       )
@@ -31,7 +31,7 @@ warn
         ]
         [
           "services"
-          "waagent"
+          "walinuxagent"
           "settings"
           "Logs"
           "Verbose"
@@ -46,7 +46,7 @@ warn
         ]
         [
           "services"
-          "waagent"
+          "walinuxagent"
           "settings"
           "ResourceDisk"
           "Format"
diff --git a/nixos/modules/virtualisation/azure-common.nix b/nixos/modules/virtualisation/azure-common.nix
index d75eff323575..5efdb722c47f 100644
--- a/nixos/modules/virtualisation/azure-common.nix
+++ b/nixos/modules/virtualisation/azure-common.nix
@@ -22,7 +22,7 @@ in
   };
 
   config = {
-    services.waagent.enable = true;
+    services.walinuxagent.enable = true;
 
     # Enable cloud-init by default for waagent.
     # Otherwise waagent would try manage networking using ifupdown,
diff --git a/nixos/modules/virtualisation/waagent.nix b/nixos/modules/virtualisation/waagent.nix
deleted file mode 100644
index 7020dbc72b06..000000000000
--- a/nixos/modules/virtualisation/waagent.nix
+++ /dev/null
@@ -1,382 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-let
-  cfg = config.services.waagent;
-
-  # Format for waagent.conf
-  settingsFormat = {
-    type =
-      with types;
-      let
-        singleAtom =
-          (nullOr (oneOf [
-            bool
-            str
-            int
-            float
-          ]))
-          // {
-            description = "atom (bool, string, int or float) or null";
-          };
-        atom = either singleAtom (listOf singleAtom) // {
-          description = singleAtom.description + " or a list of them";
-        };
-      in
-      attrsOf (
-        either atom (attrsOf atom)
-        // {
-          description = atom.description + " or an attribute set of them";
-        }
-      );
-    generate =
-      name: value:
-      let
-        # Transform non-attribute values
-        transform =
-          x:
-          # Transform bool to "y" or "n"
-          if (isBool x) then
-            (if x then "y" else "n")
-          # Concatenate list items with comma
-          else if (isList x) then
-            concatStringsSep "," (map transform x)
-          else
-            toString x;
-
-        # Convert to format of waagent.conf
-        recurse =
-          path: value:
-          if builtins.isAttrs value then
-            pipe value [
-              (mapAttrsToList (k: v: recurse (path ++ [ k ]) v))
-              concatLists
-            ]
-          else
-            [
-              {
-                name = concatStringsSep "." path;
-                inherit value;
-              }
-            ];
-        convert =
-          attrs:
-          pipe (recurse [ ] attrs) [
-            # Filter out null values and empty lists
-            (filter (kv: kv.value != null && kv.value != [ ]))
-            # Transform to Key=Value form, then concatenate
-            (map (kv: "${kv.name}=${transform kv.value}"))
-            (concatStringsSep "\n")
-          ];
-      in
-      pkgs.writeText name (convert value);
-  };
-
-  settingsType = types.submodule {
-    freeformType = settingsFormat.type;
-    options = {
-      Provisioning = {
-        Enable = mkOption {
-          type = types.bool;
-          default = !config.services.cloud-init.enable;
-          defaultText = literalExpression "!config.services.cloud-init.enable";
-          description = ''
-            Whether to enable provisioning functionality in the agent.
-
-            If provisioning is disabled, SSH host and user keys in the image are preserved
-            and configuration in the Azure provisioning API is ignored.
-
-            Set to `false` if cloud-init is used for provisioning tasks.
-          '';
-        };
-
-        Agent = mkOption {
-          type = types.enum [
-            "auto"
-            "waagent"
-            "cloud-init"
-            "disabled"
-          ];
-          default = "auto";
-          description = ''
-            Which provisioning agent to use.
-          '';
-        };
-      };
-
-      ResourceDisk = {
-        Format = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If set to `true`, waagent formats and mounts the resource disk that the platform provides,
-            unless the file system type in `ResourceDisk.FileSystem` is set to `ntfs`.
-            The agent makes a single Linux partition (ID 83) available on the disk.
-            This partition isn't formatted if it can be successfully mounted.
-
-            This configuration has no effect if resource disk is managed by cloud-init.
-          '';
-        };
-
-        FileSystem = mkOption {
-          type = types.str;
-          default = "ext4";
-          description = ''
-            The file system type for the resource disk.
-            If the string is `X`, then `mkfs.X` should be present in the environment.
-            You can add additional filesystem packages using `services.waagent.extraPackages`.
-
-            This configuration has no effect if resource disk is managed by cloud-init.
-          '';
-        };
-
-        MountPoint = mkOption {
-          type = types.str;
-          default = "/mnt/resource";
-          description = ''
-            This option specifies the path at which the resource disk is mounted.
-            The resource disk is a temporary disk and might be emptied when the VM is deprovisioned.
-
-            This configuration has no effect if resource disk is managed by cloud-init.
-          '';
-        };
-
-        MountOptions = mkOption {
-          type = with types; listOf str;
-          default = [ ];
-          example = [
-            "nodev"
-            "nosuid"
-          ];
-          description = ''
-            This option specifies disk mount options to be passed to the `mount -o` command.
-            For more information, see the {manpage}`mount(8)` manual page.
-          '';
-        };
-
-        EnableSwap = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If enabled, the agent creates a swap file (`/swapfile`) on the resource disk
-            and adds it to the system swap space.
-
-            This configuration has no effect if resource disk is managed by cloud-init.
-          '';
-        };
-
-        SwapSizeMB = mkOption {
-          type = types.int;
-          default = 0;
-          description = ''
-            Specifies the size of the swap file in MiB (1024×1024 bytes).
-
-            This configuration has no effect if resource disk is managed by cloud-init.
-          '';
-        };
-      };
-
-      Logs.Verbose = lib.mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          If you set this option, log verbosity is boosted.
-          Waagent logs to `/var/log/waagent.log` and uses the system logrotate functionality to rotate logs.
-        '';
-      };
-
-      OS = {
-        EnableRDMA = lib.mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            If enabled, the agent attempts to install and then load an RDMA kernel driver
-            that matches the version of the firmware on the underlying hardware.
-          '';
-        };
-
-        RootDeviceScsiTimeout = lib.mkOption {
-          type = types.nullOr types.int;
-          default = 300;
-          description = ''
-            Configures the SCSI timeout in seconds on the OS disk and data drives.
-            If set to `null`, the system defaults are used.
-          '';
-        };
-      };
-
-      HttpProxy = {
-        Host = lib.mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          description = ''
-            If you set http proxy, waagent will use is proxy to access the Internet.
-          '';
-        };
-
-        Port = lib.mkOption {
-          type = types.nullOr types.port;
-          default = null;
-          description = ''
-            If you set http proxy, waagent will use this proxy to access the Internet.
-          '';
-        };
-      };
-
-      AutoUpdate.UpdateToLatestVersion = lib.mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether or not to enable auto-update of the Extension Handler.
-        '';
-      };
-    };
-  };
-in
-{
-  options.services.waagent = {
-    enable = lib.mkEnableOption "Windows Azure Linux Agent";
-
-    package = lib.mkPackageOption pkgs "walinuxagent" { };
-
-    extraPackages = lib.mkOption {
-      default = [ ];
-      description = ''
-        Additional packages to add to the waagent {env}`PATH`.
-      '';
-      example = lib.literalExpression "[ pkgs.powershell ]";
-      type = lib.types.listOf lib.types.package;
-    };
-
-    settings = lib.mkOption {
-      type = settingsType;
-      default = { };
-      description = ''
-        The waagent.conf configuration, see <https://learn.microsoft.com/en-us/azure/virtual-machines/extensions/agent-linux> for documentation.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = (cfg.settings.HttpProxy.Host != null) -> (cfg.settings.HttpProxy.Port != null);
-        message = "Option services.waagent.settings.HttpProxy.Port must be set if services.waagent.settings.HttpProxy.Host is set.";
-      }
-    ];
-
-    boot.initrd.kernelModules = [ "ata_piix" ];
-    networking.firewall.allowedUDPPorts = [ 68 ];
-
-    services.udev.packages = with pkgs; [ walinuxagent ];
-
-    boot.initrd.services.udev = with pkgs; {
-      # Provide waagent-shipped udev rules in initrd too.
-      packages = [ walinuxagent ];
-      # udev rules shell out to chmod, cut and readlink, which are all
-      # provided by pkgs.coreutils, which is in services.udev.path, but not
-      # boot.initrd.services.udev.binPackages.
-      binPackages = [ coreutils ];
-    };
-
-    networking.dhcpcd.persistent = true;
-
-    services.logrotate = {
-      enable = true;
-      settings."/var/log/waagent.log" = {
-        compress = true;
-        frequency = "monthly";
-        rotate = 6;
-      };
-    };
-
-    # Write settings to /etc/waagent.conf
-    environment.etc."waagent.conf".source = settingsFormat.generate "waagent.conf" cfg.settings;
-
-    systemd.targets.provisioned = {
-      description = "Services Requiring Azure VM provisioning to have finished";
-    };
-
-    systemd.services.consume-hypervisor-entropy = {
-      description = "Consume entropy in ACPI table provided by Hyper-V";
-
-      wantedBy = [
-        "sshd.service"
-        "waagent.service"
-      ];
-      before = [
-        "sshd.service"
-        "waagent.service"
-      ];
-
-      path = [ pkgs.coreutils ];
-      script = ''
-        echo "Fetching entropy..."
-        cat /sys/firmware/acpi/tables/OEM0 > /dev/random
-      '';
-      serviceConfig.Type = "oneshot";
-      serviceConfig.RemainAfterExit = true;
-      serviceConfig.StandardError = "journal+console";
-      serviceConfig.StandardOutput = "journal+console";
-    };
-
-    systemd.services.waagent = {
-      wantedBy = [ "multi-user.target" ];
-      after = [
-        "network-online.target"
-      ]
-      ++ lib.optionals config.services.cloud-init.enable [ "cloud-init.service" ];
-      wants = [
-        "network-online.target"
-        "sshd.service"
-        "sshd-keygen.service"
-      ];
-
-      path =
-        with pkgs;
-        [
-          e2fsprogs
-          bash
-          findutils
-          gnugrep
-          gnused
-          iproute2
-          iptables
-          openssh
-          openssl
-          parted
-
-          # for hostname
-          net-tools
-          # for pidof
-          procps
-          # for useradd, usermod
-          shadow
-
-          util-linux # for (u)mount, fdisk, sfdisk, mkswap
-          # waagent's Microsoft.CPlat.Core.RunCommandLinux needs lsof
-          lsof
-        ]
-        ++ cfg.extraPackages;
-      description = "Windows Azure Agent Service";
-      unitConfig.ConditionPathExists = "/etc/waagent.conf";
-      serviceConfig = {
-        ExecStart = "${lib.getExe cfg.package} -daemon";
-        Type = "simple";
-        Restart = "always";
-        Slice = "azure.slice";
-        MemoryAccounting = true;
-      };
-    };
-
-    # waagent will generate files under /etc/sudoers.d during provisioning
-    security.sudo.extraConfig = ''
-      #includedir /etc/sudoers.d
-    '';
-  };
-}
diff --git a/nixos/modules/virtualisation/walinuxagent.nix b/nixos/modules/virtualisation/walinuxagent.nix
new file mode 100644
index 000000000000..66a9a27ddace
--- /dev/null
+++ b/nixos/modules/virtualisation/walinuxagent.nix
@@ -0,0 +1,393 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+let
+  cfg = config.services.walinuxagent;
+
+  # Format for waagent.conf
+  settingsFormat = {
+    type =
+      with types;
+      let
+        singleAtom =
+          (nullOr (oneOf [
+            bool
+            str
+            int
+            float
+          ]))
+          // {
+            description = "atom (bool, string, int or float) or null";
+          };
+        atom = either singleAtom (listOf singleAtom) // {
+          description = singleAtom.description + " or a list of them";
+        };
+      in
+      attrsOf (
+        either atom (attrsOf atom)
+        // {
+          description = atom.description + " or an attribute set of them";
+        }
+      );
+    generate =
+      name: value:
+      let
+        # Transform non-attribute values
+        transform =
+          x:
+          # Transform bool to "y" or "n"
+          if (isBool x) then
+            (if x then "y" else "n")
+          # Concatenate list items with comma
+          else if (isList x) then
+            concatStringsSep "," (map transform x)
+          else
+            toString x;
+
+        # Convert to format of waagent.conf
+        recurse =
+          path: value:
+          if builtins.isAttrs value then
+            pipe value [
+              (mapAttrsToList (k: v: recurse (path ++ [ k ]) v))
+              concatLists
+            ]
+          else
+            [
+              {
+                name = concatStringsSep "." path;
+                inherit value;
+              }
+            ];
+        convert =
+          attrs:
+          pipe (recurse [ ] attrs) [
+            # Filter out null values and empty lists
+            (filter (kv: kv.value != null && kv.value != [ ]))
+            # Transform to Key=Value form, then concatenate
+            (map (kv: "${kv.name}=${transform kv.value}"))
+            (concatStringsSep "\n")
+          ];
+      in
+      pkgs.writeText name (convert value);
+  };
+
+  settingsType = types.submodule {
+    freeformType = settingsFormat.type;
+    options = {
+      Provisioning = {
+        Enable = mkOption {
+          type = types.bool;
+          default = !config.services.cloud-init.enable;
+          defaultText = literalExpression "!config.services.cloud-init.enable";
+          description = ''
+            Whether to enable provisioning functionality in the agent.
+
+            If provisioning is disabled, SSH host and user keys in the image are preserved
+            and configuration in the Azure provisioning API is ignored.
+
+            Set to `false` if cloud-init is used for provisioning tasks.
+          '';
+        };
+
+        Agent = mkOption {
+          type = types.enum [
+            "auto"
+            "waagent"
+            "cloud-init"
+            "disabled"
+          ];
+          default = "auto";
+          description = ''
+            Which provisioning agent to use.
+          '';
+        };
+      };
+
+      ResourceDisk = {
+        Format = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            If set to `true`, waagent formats and mounts the resource disk that the platform provides,
+            unless the file system type in `ResourceDisk.FileSystem` is set to `ntfs`.
+            The agent makes a single Linux partition (ID 83) available on the disk.
+            This partition isn't formatted if it can be successfully mounted.
+
+            This configuration has no effect if resource disk is managed by cloud-init.
+          '';
+        };
+
+        FileSystem = mkOption {
+          type = types.str;
+          default = "ext4";
+          description = ''
+            The file system type for the resource disk.
+            If the string is `X`, then `mkfs.X` should be present in the environment.
+            You can add additional filesystem packages using `services.walinuxagent.extraPackages`.
+
+            This configuration has no effect if resource disk is managed by cloud-init.
+          '';
+        };
+
+        MountPoint = mkOption {
+          type = types.str;
+          default = "/mnt/resource";
+          description = ''
+            This option specifies the path at which the resource disk is mounted.
+            The resource disk is a temporary disk and might be emptied when the VM is deprovisioned.
+
+            This configuration has no effect if resource disk is managed by cloud-init.
+          '';
+        };
+
+        MountOptions = mkOption {
+          type = with types; listOf str;
+          default = [ ];
+          example = [
+            "nodev"
+            "nosuid"
+          ];
+          description = ''
+            This option specifies disk mount options to be passed to the `mount -o` command.
+            For more information, see the {manpage}`mount(8)` manual page.
+          '';
+        };
+
+        EnableSwap = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            If enabled, the agent creates a swap file (`/swapfile`) on the resource disk
+            and adds it to the system swap space.
+
+            This configuration has no effect if resource disk is managed by cloud-init.
+          '';
+        };
+
+        SwapSizeMB = mkOption {
+          type = types.int;
+          default = 0;
+          description = ''
+            Specifies the size of the swap file in MiB (1024×1024 bytes).
+
+            This configuration has no effect if resource disk is managed by cloud-init.
+          '';
+        };
+      };
+
+      Logs.Verbose = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          If you set this option, log verbosity is boosted.
+          Waagent logs to `/var/log/waagent.log` and uses the system logrotate functionality to rotate logs.
+        '';
+      };
+
+      OS = {
+        EnableRDMA = lib.mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            If enabled, the agent attempts to install and then load an RDMA kernel driver
+            that matches the version of the firmware on the underlying hardware.
+          '';
+        };
+
+        RootDeviceScsiTimeout = lib.mkOption {
+          type = types.nullOr types.int;
+          default = 300;
+          description = ''
+            Configures the SCSI timeout in seconds on the OS disk and data drives.
+            If set to `null`, the system defaults are used.
+          '';
+        };
+      };
+
+      HttpProxy = {
+        Host = lib.mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            If you set http proxy, waagent will use is proxy to access the Internet.
+          '';
+        };
+
+        Port = lib.mkOption {
+          type = types.nullOr types.port;
+          default = null;
+          description = ''
+            If you set http proxy, waagent will use this proxy to access the Internet.
+          '';
+        };
+      };
+
+      AutoUpdate.UpdateToLatestVersion = lib.mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether or not to enable auto-update of the Extension Handler.
+        '';
+      };
+    };
+  };
+in
+{
+  # Rename each option separately, so that nested `mkForce`, `mkIf` etc. in
+  # definitions of the old options keep working.
+  imports =
+    map (name: mkRenamedOptionModule [ "services" "waagent" name ] [ "services" "walinuxagent" name ])
+      [
+        "enable"
+        "extraPackages"
+        "package"
+        "settings"
+      ];
+
+  options.services.walinuxagent = {
+    enable = lib.mkEnableOption "Windows Azure Linux Agent";
+
+    package = lib.mkPackageOption pkgs "walinuxagent" { };
+
+    extraPackages = lib.mkOption {
+      default = [ ];
+      description = ''
+        Additional packages to add to the waagent {env}`PATH`.
+      '';
+      example = lib.literalExpression "[ pkgs.powershell ]";
+      type = lib.types.listOf lib.types.package;
+    };
+
+    settings = lib.mkOption {
+      type = settingsType;
+      default = { };
+      description = ''
+        The waagent.conf configuration, see <https://learn.microsoft.com/en-us/azure/virtual-machines/extensions/agent-linux> for documentation.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = (cfg.settings.HttpProxy.Host != null) -> (cfg.settings.HttpProxy.Port != null);
+        message = "Option services.walinuxagent.settings.HttpProxy.Port must be set if services.walinuxagent.settings.HttpProxy.Host is set.";
+      }
+    ];
+
+    boot.initrd.kernelModules = [ "ata_piix" ];
+    networking.firewall.allowedUDPPorts = [ 68 ];
+
+    services.udev.packages = with pkgs; [ walinuxagent ];
+
+    boot.initrd.services.udev = with pkgs; {
+      # Provide waagent-shipped udev rules in initrd too.
+      packages = [ walinuxagent ];
+      # udev rules shell out to chmod, cut and readlink, which are all
+      # provided by pkgs.coreutils, which is in services.udev.path, but not
+      # boot.initrd.services.udev.binPackages.
+      binPackages = [ coreutils ];
+    };
+
+    networking.dhcpcd.persistent = true;
+
+    services.logrotate = {
+      enable = true;
+      settings."/var/log/waagent.log" = {
+        compress = true;
+        frequency = "monthly";
+        rotate = 6;
+      };
+    };
+
+    # Write settings to /etc/waagent.conf
+    environment.etc."waagent.conf".source = settingsFormat.generate "waagent.conf" cfg.settings;
+
+    systemd.targets.provisioned = {
+      description = "Services Requiring Azure VM provisioning to have finished";
+    };
+
+    systemd.services.consume-hypervisor-entropy = {
+      description = "Consume entropy in ACPI table provided by Hyper-V";
+
+      wantedBy = [
+        "sshd.service"
+        "waagent.service"
+      ];
+      before = [
+        "sshd.service"
+        "waagent.service"
+      ];
+
+      path = [ pkgs.coreutils ];
+      script = ''
+        echo "Fetching entropy..."
+        cat /sys/firmware/acpi/tables/OEM0 > /dev/random
+      '';
+      serviceConfig.Type = "oneshot";
+      serviceConfig.RemainAfterExit = true;
+      serviceConfig.StandardError = "journal+console";
+      serviceConfig.StandardOutput = "journal+console";
+    };
+
+    systemd.services.waagent = {
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optionals config.services.cloud-init.enable [ "cloud-init.service" ];
+      wants = [
+        "network-online.target"
+        "sshd.service"
+        "sshd-keygen.service"
+      ];
+
+      path =
+        with pkgs;
+        [
+          e2fsprogs
+          bash
+          findutils
+          gnugrep
+          gnused
+          iproute2
+          iptables
+          openssh
+          openssl
+          parted
+
+          # for hostname
+          net-tools
+          # for pidof
+          procps
+          # for useradd, usermod
+          shadow
+
+          util-linux # for (u)mount, fdisk, sfdisk, mkswap
+          # waagent's Microsoft.CPlat.Core.RunCommandLinux needs lsof
+          lsof
+        ]
+        ++ cfg.extraPackages;
+      description = "Windows Azure Agent Service";
+      unitConfig.ConditionPathExists = "/etc/waagent.conf";
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} -daemon";
+        Type = "simple";
+        Restart = "always";
+        Slice = "azure.slice";
+        MemoryAccounting = true;
+      };
+    };
+
+    # waagent will generate files under /etc/sudoers.d during provisioning
+    security.sudo.extraConfig = ''
+      #includedir /etc/sudoers.d
+    '';
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..4ef3c001a87c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2046,8 +2046,8 @@ in
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
   w3m = runTest ./w3m.nix;
-  waagent = runTest ./waagent.nix;
   wakapi = runTest ./wakapi.nix;
+  walinuxagent = runTest ./walinuxagent.nix;
   wanderer = runTest ./wanderer.nix;
   warpgate = runTest ./warpgate.nix;
   warzone2100 = runTest ./warzone2100.nix;
diff --git a/nixos/tests/waagent.nix b/nixos/tests/waagent.nix
deleted file mode 100644
index f12f393f2597..000000000000
--- a/nixos/tests/waagent.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib, pkgs, ... }:
-let
-  confPath = "/etc/waagent.conf";
-in
-{
-  name = "waagent";
-
-  meta = {
-    maintainers = with lib.maintainers; [ codgician ];
-  };
-
-  nodes.machine = {
-    services.waagent = {
-      enable = true;
-      settings = {
-        Provisioning = {
-          Enable = false;
-          Agent = "waagent";
-          DeleteRootPassword = false;
-          RegenerateSshHostKeyPair = false;
-          SshHostKeyPairType = "ed25519";
-          MonitorHostName = false;
-        };
-        ResourceDisk = {
-          Format = false;
-          MountOptions = [
-            "compress=lzo"
-            "mode=0600"
-          ];
-        };
-        OS.RootDeviceScsiTimeout = 300;
-        HttpProxy = {
-          Host = null;
-          Port = null;
-        };
-        CGroups = {
-          EnforceLimits = false;
-          Excluded = [ ];
-        };
-      };
-    };
-  };
-
-  testScript = ''
-    # Defined values should be reflected in waagent.conf
-    machine.succeed("grep -q '^Provisioning.Enable=n$' '${confPath}'")
-    machine.succeed("grep -q '^Provisioning.Agent=waagent$' '${confPath}'")
-    machine.succeed("grep -q '^Provisioning.DeleteRootPassword=n$' '${confPath}'")
-    machine.succeed("grep -q '^Provisioning.RegenerateSshHostKeyPair=n$' '${confPath}'")
-    machine.succeed("grep -q '^Provisioning.SshHostKeyPairType=ed25519$' '${confPath}'")
-    machine.succeed("grep -q '^Provisioning.MonitorHostName=n$' '${confPath}'")
-    machine.succeed("grep -q '^ResourceDisk.Format=n$' '${confPath}'")
-    machine.succeed("grep -q '^ResourceDisk.MountOptions=compress=lzo,mode=0600$' '${confPath}'")
-    machine.succeed("grep -q '^OS.RootDeviceScsiTimeout=300$' '${confPath}'")
-
-    # Undocumented options should also be supported
-    machine.succeed("grep -q '^CGroups.EnforceLimits=n$' '${confPath}'")
-
-    # Null values should be skipped and not exist in waagent.conf
-    machine.fail("grep -q '^HttpProxy.Host=' '${confPath}'")
-    machine.fail("grep -q '^HttpProxy.Port=' '${confPath}'")
-
-    # Empty lists should be skipped and not exist in waagent.conf
-    machine.fail("grep -q '^CGroups.Excluded=' '${confPath}'")
-
-    # Test service start
-    # Skip testing actual functionality due to lacking Azure infrasturcture
-    machine.wait_for_unit("waagent.service")
-  '';
-}
diff --git a/nixos/tests/walinuxagent.nix b/nixos/tests/walinuxagent.nix
new file mode 100644
index 000000000000..708ba20cae18
--- /dev/null
+++ b/nixos/tests/walinuxagent.nix
@@ -0,0 +1,70 @@
+{ lib, pkgs, ... }:
+let
+  confPath = "/etc/waagent.conf";
+in
+{
+  name = "walinuxagent";
+
+  meta = {
+    maintainers = with lib.maintainers; [ codgician ];
+  };
+
+  nodes.machine = {
+    services.walinuxagent = {
+      enable = true;
+      settings = {
+        Provisioning = {
+          Enable = false;
+          Agent = "waagent";
+          DeleteRootPassword = false;
+          RegenerateSshHostKeyPair = false;
+          SshHostKeyPairType = "ed25519";
+          MonitorHostName = false;
+        };
+        ResourceDisk = {
+          Format = false;
+          MountOptions = [
+            "compress=lzo"
+            "mode=0600"
+          ];
+        };
+        OS.RootDeviceScsiTimeout = 300;
+        HttpProxy = {
+          Host = null;
+          Port = null;
+        };
+        CGroups = {
+          EnforceLimits = false;
+          Excluded = [ ];
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    # Defined values should be reflected in waagent.conf
+    machine.succeed("grep -q '^Provisioning.Enable=n$' '${confPath}'")
+    machine.succeed("grep -q '^Provisioning.Agent=waagent$' '${confPath}'")
+    machine.succeed("grep -q '^Provisioning.DeleteRootPassword=n$' '${confPath}'")
+    machine.succeed("grep -q '^Provisioning.RegenerateSshHostKeyPair=n$' '${confPath}'")
+    machine.succeed("grep -q '^Provisioning.SshHostKeyPairType=ed25519$' '${confPath}'")
+    machine.succeed("grep -q '^Provisioning.MonitorHostName=n$' '${confPath}'")
+    machine.succeed("grep -q '^ResourceDisk.Format=n$' '${confPath}'")
+    machine.succeed("grep -q '^ResourceDisk.MountOptions=compress=lzo,mode=0600$' '${confPath}'")
+    machine.succeed("grep -q '^OS.RootDeviceScsiTimeout=300$' '${confPath}'")
+
+    # Undocumented options should also be supported
+    machine.succeed("grep -q '^CGroups.EnforceLimits=n$' '${confPath}'")
+
+    # Null values should be skipped and not exist in waagent.conf
+    machine.fail("grep -q '^HttpProxy.Host=' '${confPath}'")
+    machine.fail("grep -q '^HttpProxy.Port=' '${confPath}'")
+
+    # Empty lists should be skipped and not exist in waagent.conf
+    machine.fail("grep -q '^CGroups.Excluded=' '${confPath}'")
+
+    # Test service start
+    # Skip testing actual functionality due to lacking Azure infrasturcture
+    machine.wait_for_unit("waagent.service")
+  '';
+}
diff --git a/pkgs/by-name/wa/walinuxagent/package.nix b/pkgs/by-name/wa/walinuxagent/package.nix
index 6902f2c49e91..7e6c0921d5f6 100644
--- a/pkgs/by-name/wa/walinuxagent/package.nix
+++ b/pkgs/by-name/wa/walinuxagent/package.nix
@@ -78,7 +78,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
   dontWrapPythonPrograms = false;
 
   passthru.tests = {
-    inherit (nixosTests) waagent;
+    inherit (nixosTests) walinuxagent;
   };
 
   meta = {
