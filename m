From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a containerd module
Date: Mon, 29 Jan 2018 23:53:57 +0000
Message-ID: <34402.patch.b7796abe288d@nixpkgs.nixlore.dev>
In-Reply-To: <34402@nixpkgs.nixlore.dev>
References: <34402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34402/commits/b7796abe288ddb2edbdb90b1ffd01f5e52cafed7
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This add a containerd module so you can have a containerd systemd service
running and using it with other tools. One possibility is to make dockerd
using this containerd service using `--containerd` flag on dockerd

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/virtualisation/containerd.nix | 67 +++++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/virtualisation/containerd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 28f536056bf1..2bd429e47c0e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -982,6 +982,7 @@
   ./testing/service-runner.nix
   ./virtualisation/anbox.nix
   ./virtualisation/container-config.nix
+  ./virtualisation/containerd.nix
   ./virtualisation/containers.nix
   ./virtualisation/nixos-containers.nix
   ./virtualisation/oci-containers.nix
diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
new file mode 100644
index 000000000000..f961d18fd288
--- /dev/null
+++ b/nixos/modules/virtualisation/containerd.nix
@@ -0,0 +1,67 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.virtualisation.containerd;
+in
+{
+  options.virtualisation.containerd = {
+    enable = mkEnableOption "Containerd container runtime";
+
+    listenOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ "/run/containerd/containerd.sock" ];
+      description =
+        ''
+          A list of unix and TCP socket containerd should listen to. The format follows
+          ListenStream as described in systemd.socket(5).
+        '';
+    };
+
+    packages = mkOption {
+      type = types.listOf types.package;
+      default = [ pkgs.runc ];
+      defaultText = "[ pkgs.runc ]";
+      description = "List of packages to be added to containerd service path";
+    };
+
+    extraOptions = mkOption {
+      type = types.separatedString " ";
+      default = "";
+      description =
+        ''
+          The extra command-line options to pass to
+          <command>containerd</command> daemon.
+        '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.containerd ];
+    systemd.packages = [ pkgs.containerd ];
+
+    systemd.services.containerd = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.containerd}/bin/containerd ${cfg.extraOptions}";
+      };
+      path = [ pkgs.containerd ] ++ cfg.packages;
+    };
+
+
+    systemd.sockets.containerd = {
+      description = "Containerd Socket for the API";
+      wantedBy = [ "sockets.target" ];
+      socketConfig = {
+        ListenStream = cfg.listenOptions;
+        SocketMode = "0660";
+        SocketUser = "root";
+        SocketGroup = "root";
+      };
+    };
+
+  };
+
+
+}
