From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] some work on a hyperd service module
Date: Wed, 18 Jan 2017 10:51:38 +0000
Message-ID: <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
In-Reply-To: <21966@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966/commits/d0a552bf8c7ff2757f81758a8422bd125b358765
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix              |   2 +
 nixos/modules/module-list.nix           |   2 +
 nixos/modules/virtualisation/hyperd.nix | 145 ++++++++++++++++++++++++
 nixos/tests/hyperd.nix                  |  24 ++++
 4 files changed, 173 insertions(+)
 create mode 100644 nixos/modules/virtualisation/hyperd.nix
 create mode 100644 nixos/tests/hyperd.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index de69ada5bfe7..ff21130065a9 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -283,6 +283,7 @@
       keystone = 265;
       glance = 266;
       couchpotato = 267;
+      hyperd = 268;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -536,6 +537,7 @@
       keystone = 265;
       glance = 266;
       couchpotato = 267;
+      hyperd = 268;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 395d2ecb93c0..4dc2313a6d57 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -644,4 +644,6 @@
   ./virtualisation/xe-guest-utilities.nix
   ./virtualisation/openstack/keystone.nix
   ./virtualisation/openstack/glance.nix
+  ./virtualisation/hyperd.nix
 ]
+
diff --git a/nixos/modules/virtualisation/hyperd.nix b/nixos/modules/virtualisation/hyperd.nix
new file mode 100644
index 000000000000..ff26b09e72d8
--- /dev/null
+++ b/nixos/modules/virtualisation/hyperd.nix
@@ -0,0 +1,145 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.virtualisation.hyperd;
+  vswitch = config.virtualisation.vswitch;
+  configFile = pkgs.writeText "hyperd.conf" ''
+    Host = unix:///var/run/hyper.sock
+    Kernel = ${cfg.kernel}
+    Initrd = ${cfg.initrd}
+    Bridge = ${cfg.bridge}
+    BridgeIP =${cfg.bridge_ip} 
+    ${cfg.extraConfig}
+  '';
+
+in {
+
+  ###### interface
+
+  options = {
+
+    virtualisation.hyperd.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        This option enables hyperd, a daemon that manages
+        virtual machines to run docker containers.
+        Users in the "hyperd" group can interact with
+        the daemon (e.g. to start or stop VMs) using the
+        <command>hyperctl</command> command line tool, among others.
+      '';
+    };
+
+    virtualisation.hyperd.kernel = mkOption {
+      type = types.path;
+      default = "/nope";
+      description = ''
+        TODO
+      '';
+    };
+
+    virtualisation.hyperd.initrd = mkOption {
+      type = types.path;
+      default = "/nope";
+      description = ''
+        TODO
+      '';
+    };
+
+    virtualisation.hyperd.bridge = mkOption {
+      type = types.str;
+      default = "hyper0";
+      description = ''
+        Bridge to be used.
+      '';
+    };
+
+    virtualisation.hyperd.bridge_ip = mkOption {
+      type = types.str;
+      default = "192.168.123.0/24";
+      description = ''
+        IP range of the bridge.
+      '';
+    };
+
+    virtualisation.hyperd.extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the hyperd configuration file,
+        hyperd.conf.
+      '';
+    };
+
+
+    virtualisation.hyperd.extraOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Extra command line arguments passed to hyperd on startup.
+      '';
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.hyperd ];
+
+    users.extraGroups.hyperd.gid = config.ids.gids.hyperd;
+
+    systemd.services.hyperd = {
+      description = "Hyperd Virtual Machine Management Daemon";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "systemd-udev-settle.service" ];
+
+      path = [
+#          pkgs.bridge-utils
+#          pkgs.dmidecode
+#          pkgs.dnsmasq
+#          pkgs.ebtables
+#          pkgs.qemu_kvm
+        ];
+
+      preStart = ''
+#        rm -f /var/run/hyperd.pid
+
+#        mkdir -p /var/lib/libvirt
+#        mkdir -p /var/lib/libvirt/dnsmasq
+#
+#        chmod 755 /var/lib/libvirt
+#        chmod 755 /var/lib/libvirt/dnsmasq
+
+      ''; # */
+
+      serviceConfig = {
+        ExecStart = ''
+          @${pkgs.hyperd}/bin/hyperd \
+          -logtostderr \
+          -v=0 \
+          -config "${configFile}" \
+          ${concatStringsSep " " cfg.extraOptions}'';
+        Type = "notify";
+        KillMode = "process"; # when stopping, leave the VMs alone
+        Restart = "on-failure";
+      };
+    };
+
+    systemd.sockets.virtlockd = {
+      description = "Virtual machine lock manager socket";
+      wantedBy = [ "sockets.target" ];
+      listenStreams = [ "/run/libvirt/virtlockd-sock" ];
+    };
+
+    systemd.services.virtlockd = {
+      description = "Virtual machine lock manager";
+      serviceConfig.ExecStart = "@${pkgs.libvirt}/sbin/virtlockd virtlockd";
+    };
+  };
+}
diff --git a/nixos/tests/hyperd.nix b/nixos/tests/hyperd.nix
new file mode 100644
index 000000000000..3db2f53910b5
--- /dev/null
+++ b/nixos/tests/hyperd.nix
@@ -0,0 +1,24 @@
+{ system ? builtins.currentSystem }:
+
+with import ../lib/testing.nix { inherit system; };
+with import ../lib/qemu-flags.nix;
+with pkgs.lib;
+{
+  hyperd = makeTest {
+    name = "hyperd";
+
+   machine= { config, pkgs, lib, nodes, ... }: {
+     virtualisation.memorySize = 768;
+     virtualisation.diskSize = 2048;
+
+     virtualisation.hyperd.enable = true;
+   };
+
+    testScript = ''
+      startAll;
+
+      $machine->waitUntilSucceeds("hyperctl run redis")
+
+    '';
+  };
+}
