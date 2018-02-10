From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/55] vms module: add options
Date: Sat, 10 Feb 2018 22:14:49 +0000
Message-ID: <34823.patch.cead6b748620@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/cead6b74862001cd4d6452b63222c553e29f82e2
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/virtualisation/vms.nix | 163 +++++++++++++++++++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 nixos/modules/virtualisation/vms.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d9d80bcff818..af80d4ca169a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -761,6 +761,7 @@
   ./virtualisation/rkt.nix
   ./virtualisation/virtualbox-guest.nix
   ./virtualisation/virtualbox-host.nix
+  ./virtualisation/vms.nix
   ./virtualisation/vmware-guest.nix
   ./virtualisation/xen-dom0.nix
   ./virtualisation/xe-guest-utilities.nix
diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
new file mode 100644
index 000000000000..e1e1a39ce6bb
--- /dev/null
+++ b/nixos/modules/virtualisation/vms.nix
@@ -0,0 +1,163 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.vms;
+
+  machineOpts = { name, config, ... }: {
+    options = {
+      # TODO: allow leaving these field unset and auto-fill it with a valid value
+      ip4 = mkOption {
+        type = types.str;
+        description =
+        ''
+          IPv4 address of the guest (must be in the subnet defined by
+          <replaceable>vms.ip4</replaceable>.
+        '';
+      };
+      ip6 = mkOption {
+        type = types.str;
+        description =
+        ''
+          IPv6 address of the guest (must be in the subnet defined by
+          <replaceable>vms.ip6</replaceable>.
+        '';
+      };
+
+      persistent = mkOption {
+        type = with types; listOf str;
+        description =
+          ''
+            List of paths to make persistent across reboots of the VM. Please
+            note all other paths may or may not be erased between VM reboots.
+            These paths will be stored on the host filesystem, and won't be
+            erased when the VM is removed for the configuration, in order to
+            avoid accidental data loss.
+          '';
+      };
+      shared = mkOption {
+        type = with types; attrsOf str;
+        description =
+        ''
+          Associations guest => host of files to make available to the guest.
+          These paths won't enter the store, so may be secrets. They will be
+          read by user
+          <literal>vm-<replaceable>vmname</replaceable></literal>:<literal>vm-<replaceable>vmname</replaceable></literal>.
+        ''; # TODO: Switch from running as root to running as vm-[vmname]
+      };
+      diskSize = mkOption {
+        type = types.int;
+        default = 10240;
+        description =
+          ''
+            Maximum size of the VM disk (in MiB), excluding persistent and
+            shared paths.
+          '';
+      };
+      memorySize = mkOption {
+        type = types.int;
+        default = 1024;
+        description = "Amount of RAM (in MiB) allocated to this VM.";
+      };
+
+      config = mkOption {
+        description =
+        ''
+          A specification of the desired configuration of this VM, as a NixOS
+          module.
+        '';
+        type = mkOptionType {
+          name = "Toplevel NixOS config";
+          merge = loc: defs: (import ../../lib/eval-config.nix {
+            inherit system;
+            modules =
+              let extraConfig =
+                { networking = {
+                    hostName = mkDefault name;
+                    useDHCP = false;
+                    defaultGateway = cfg.ip4.address;
+                    defaultGateway6 = cfg.ip6.address;
+                    interfaces.eth0 = {
+                      ip4.address = cfg.${name}.ip4;
+                      ip4.prefixLength = cfg.ip4.prefixLength;
+                      ip6.address = cfg.${name}.ip6;
+                      ip6.prefixLength = cfg.ip6.prefixLength;
+                    };
+                  };
+                };
+              in [ extraConfig ] ++ (map (x: x.value) defs);
+            prefix = [ "vms" "machines" name ];
+          }).config;
+        };
+      };
+    };
+  };
+
+in
+
+{
+  options.vms = {
+    bridge = mkOption {
+      type = types.str;
+      description = "Name of the bridge to use for the VMs.";
+      default = "br-vm";
+    };
+    ip4.address = mkOption {
+      type = types.str;
+      description = "IPv4 for the host on the VM bridge";
+      default = "172.16.0.1";
+    };
+    ip4.prefixLength = mkOption {
+      type = types.int;
+      description = "IPv4 prefix length for the VM bridge";
+      default = 12;
+    };
+    ip6.address = mkOption {
+      type = types.str;
+      description = "IPv6 for the host on the VM bridge.";
+      default = "fd1d:fbcd:2a87:1::";
+    };
+    ip6.prefixLength = mkOption {
+      type = types.str;
+      description = "IPv6 prefix length for the VM bridge";
+      default = 48;
+    };
+
+    persistPath = mkOption {
+      type = types.str;
+      default = "/var/lib/vm/persist";
+      description =
+        ''
+          Path inside which to put the persisted directories of VMs.
+        '';
+    };
+    imagesPath = mkOption {
+      type = types.str;
+      default = "/var/lib/vm/images";
+      description = "Path inside which to put the VM images.";
+    };
+    storesPath = mkOption {
+      type = types.str;
+      default = "/var/lib/vm/stores";
+      description = "Path to the stores";
+    };
+
+    machines = mkOption {
+      type = types.attrsOf (types.submodule machineOpts);
+      default = {};
+      # TODO: example = ?
+      description =
+        ''
+          A set of NixOS system configurations to be run as virtual machines.
+          Each VM appears as a service
+          <literal>vm-<replaceable>name</replaceable></literal> on the host
+          system, allowing it to be started and stopped via
+          <command>systemctl</command>.
+
+          Please note VMs are heavily identified by their name, so the key
+          should not be changed light-heartedly.
+        '';
+    };
+  };
+}
