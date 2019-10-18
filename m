From: "David Terry" <me@xwvvvvwx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/networking: add networking.namespaces
Date: Fri, 18 Oct 2019 10:46:11 +0000
Message-ID: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328/commits/18a38433b77348534b2ac8da6ff1d700e9a8949c
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow declarative creation of named network namespaces
---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/tasks/network-namespaces.nix | 26 ++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/tasks/network-namespaces.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bb217d873bb5..dfbb44bab1dd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -941,6 +941,7 @@
   ./tasks/network-interfaces.nix
   ./tasks/network-interfaces-systemd.nix
   ./tasks/network-interfaces-scripted.nix
+  ./tasks/network-namespaces.nix
   ./tasks/scsi-link-power-management.nix
   ./tasks/swraid.nix
   ./tasks/trackpoint.nix
diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
new file mode 100644
index 000000000000..09d23991776b
--- /dev/null
+++ b/nixos/modules/tasks/network-namespaces.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+with lib; {
+  options = {
+    networking.namespaces = mkOption {
+      default = [];
+      type = types.listOf types.str;
+      description = ''
+        A list of named network namespaces to create.
+      '';
+    };
+  };
+  config.systemd.services = builtins.listToAttrs (map (netns: {
+    name = "network-namespace-${netns}";
+    value = {
+      description = "Network Namespace: ${netns}";
+      before = [ "network-pre.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        ExecStart = "${pkgs.iproute}/bin/ip netns add ${strings.escapeShellArg netns}";
+        ExecStop = "${pkgs.iproute}/bin/ip netns del ${strings.escapeShellArg netns}";
+      };
+    };
+  }) config.networking.namespaces);
+}
