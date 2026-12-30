From: "Joerie de Gram" <j.de.gram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/matterjs-server: add matterPort and matterInterfaces options
Date: Wed, 30 Dec 2026 14:14:27 +0000
Message-ID: <609449.patch.dc5f7a5beb4a@nixpkgs.nixlore.dev>
In-Reply-To: <609449@nixpkgs.nixlore.dev>
References: <609449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609449/commits/dc5f7a5beb4a36b2486fcb15a271d9342b8c7f2d
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sleepy end devices send reports to the Matter port at an interval which
can exceed conntrack timeouts so they may end up being firewalled.

1) Add a configuration option (matterPort) to fix the Matter port as it
   uses an ephemeral port by default.

   Rename the port option to websocketPort to tell the two apart.

2) Add a configuration option (matterInterfaces) to allow configuring
   the interfaces on which to open matterPort (TCP and UDP) in the firewall
   when openFirewall is set to true.

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../home-automation/matterjs-server.nix       | 53 +++++++++++++++++--
 nixos/tests/matterjs-server.nix               |  6 +--
 2 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/home-automation/matterjs-server.nix b/nixos/modules/services/home-automation/matterjs-server.nix
index b46b0aadf707..8cea30c68afe 100644
--- a/nixos/modules/services/home-automation/matterjs-server.nix
+++ b/nixos/modules/services/home-automation/matterjs-server.nix
@@ -8,6 +8,13 @@ let
   cfg = config.services.matterjs-server;
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "matterjs-server" "port" ]
+      [ "services" "matterjs-server" "websocketPort" ]
+    )
+  ];
+
   options.services.matterjs-server = {
     enable = lib.mkEnableOption "matterjs-server, a Matter Controller WebSocket server based on Matter.js";
 
@@ -19,14 +26,41 @@ in
       description = "IP address the WebSocket API binds to.";
     };
 
-    port = lib.mkOption {
+    websocketPort = lib.mkOption {
       type = lib.types.port;
       default = 5580;
       description = "TCP port the WebSocket API listens on.";
     };
 
     openFirewall = lib.mkEnableOption null // {
-      description = "Whether to open the WebSocket API port in the firewall.";
+      description = ''
+        Whether to open the WebSocket API port in the firewall. If both
+        {option}`services.matterjs-server.matterPort` and
+        {option}`services.matterjs-server.matterInterfaces` are configured, the
+        Matter port (TCP and UDP) is opened on those interfaces as well.
+      '';
+    };
+
+    matterPort = lib.mkOption {
+      type = lib.types.nullOr lib.types.port;
+      default = null;
+      example = 5540;
+      description = "TCP and UDP port for Matter traffic with devices, an ephemeral port is used by default.";
+    };
+
+    matterInterfaces = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "enp11s0"
+        "wpan0"
+      ];
+      description = ''
+        Network interfaces used for Matter traffic with devices, on which
+        {option}`services.matterjs-server.openFirewall` opens
+        {option}`services.matterjs-server.matterPort`. This only affects the
+        firewall, the server itself listens on all interfaces.
+      '';
     };
 
     bluetoothSupport = lib.mkEnableOption ''
@@ -51,7 +85,13 @@ in
 
   config = lib.mkIf cfg.enable {
     networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
+      allowedTCPPorts = [ cfg.websocketPort ];
+      interfaces = lib.mkIf (cfg.matterPort != null) (
+        lib.genAttrs cfg.matterInterfaces (_: {
+          allowedTCPPorts = [ cfg.matterPort ];
+          allowedUDPPorts = [ cfg.matterPort ];
+        })
+      );
     };
 
     systemd.services.matterjs-server = {
@@ -64,6 +104,11 @@ in
 
       path = [ pkgs.iputils ];
 
+      # Read by matter.js itself, the server has no command-line option for it
+      environment = lib.mkIf (cfg.matterPort != null) {
+        MATTER_NETWORK_PORT = toString cfg.matterPort;
+      };
+
       serviceConfig =
         let
           bluetoothCaps = [
@@ -77,7 +122,7 @@ in
               (lib.getExe cfg.package)
               "--storage-path=%S/matterjs-server"
               "--listen-address=${cfg.listenAddress}"
-              "--port=${toString cfg.port}"
+              "--port=${toString cfg.websocketPort}"
               "--production-mode"
             ]
             ++ cfg.extraArgs
diff --git a/nixos/tests/matterjs-server.nix b/nixos/tests/matterjs-server.nix
index 2937a65a26bd..bbab65afb28c 100644
--- a/nixos/tests/matterjs-server.nix
+++ b/nixos/tests/matterjs-server.nix
@@ -11,15 +11,15 @@
   testScript =
     { containers, ... }:
     let
-      inherit (containers.machine.services.matterjs-server) listenAddress port package;
+      inherit (containers.machine.services.matterjs-server) listenAddress websocketPort package;
     in
     ''
       import json
 
       machine.wait_for_unit("matterjs-server.service")
-      machine.wait_for_open_port(${toString port})
+      machine.wait_for_open_port(${toString websocketPort})
 
-      health = json.loads(machine.succeed("curl -fsS http://${listenAddress}:${toString port}/health"))
+      health = json.loads(machine.succeed("curl -fsS http://${listenAddress}:${toString websocketPort}/health"))
       assert health["version"] == "${package.version}"
     '';
 }
