From: "Badi Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/unified-remote: create service
Date: Sat, 21 Oct 2017 22:19:58 +0000
Message-ID: <30668.patch.50bbd596597a@nixpkgs.nixlore.dev>
In-Reply-To: <30668@nixpkgs.nixlore.dev>
References: <30668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30668/commits/50bbd596597ad88d2a1d40f0ae87256021d2f2ed
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/unified-remote.nix      | 123 ++++++++++++++++++
 nixos/tests/unified-remote.nix                |  32 +++++
 3 files changed, 156 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/unified-remote.nix
 create mode 100644 nixos/tests/unified-remote.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6f00a97dd3ff..0b1f8773c0a5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -606,6 +606,7 @@
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/quassel-webserver.nix
+  ./services/web-apps/unified-remote.nix
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
diff --git a/nixos/modules/services/web-apps/unified-remote.nix b/nixos/modules/services/web-apps/unified-remote.nix
new file mode 100644
index 000000000000..85ec1e6689b1
--- /dev/null
+++ b/nixos/modules/services/web-apps/unified-remote.nix
@@ -0,0 +1,123 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.unified-remote;
+  remotesPath = "${cfg.stateDir}/remotes";
+
+in
+
+{
+  options = {
+    services.unified-remote = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        example = true;
+        description = ''
+          Whether to enable Unified Remote server.
+          Set this along with <code>openFirewall</code>.
+        '';
+      };
+
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/unified-remote";
+        description = "Path to the state directory.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Open the firewall. This should be set else Unified Remote cannot be used.";
+      };
+
+      remotesPort = mkOption {
+        type = types.int;
+        default = 9512;
+        description = "TCP port to access the remotes. Only configures the firewall.";
+      };
+
+      discoveryPort = mkOption {
+        type = types.int;
+        default = 9511;
+        description = "UDP port for autodiscovery. Only configures the firewall.";
+      };
+
+      webPort = mkOption {
+        type = types.int;
+        default = 9510;
+        description = "TCP port for the web server. Only configures the firewall.";
+      };
+
+      pkg = mkOption {
+        type = types.package;
+        default = pkgs.unified-remote;
+        description = "The Unified Remote derivation to use.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "unified-remote";
+        description = "The user to run Unified Remote as.";
+      };
+
+      uinputGroup = mkOption {
+        type = types.str;
+        default = "uinput";
+        description = "The group to enable access to /dev/uinput";
+      };
+
+    };
+  };
+
+  config = mkMerge [
+
+    (mkIf cfg.enable {
+      boot.kernelModules = [ "uinput" ];
+
+      services.udev.extraRules = ''
+        KERNEL=="uinput", GROUP="${cfg.uinputGroup}", MODE="0660", TAG+="unified-remote"
+      '';
+
+      users.users."${cfg.user}" = {
+        extraGroups = [ cfg.uinputGroup ];
+        isSystemUser = true;
+        home = cfg.stateDir;
+        createHome = true;
+      };
+
+      users.groups = builtins.listToAttrs [
+        { name = cfg.uinputGroup; value = {}; }
+      ];
+
+      systemd.services.unified-remote = {
+        enable = true;
+        description = "Unified Remote server";
+        wantedBy = [ "multi-user.target" ];
+        path = [ pkgs.unified-remote pkgs.rsync ];
+        serviceConfig.User = cfg.user;
+        serviceConfig.Type = "forking";
+        serviceConfig.PIDFile = "${cfg.stateDir}/pid";
+        script = ''
+          rsync --chmod=D0700,F0600 -r --delete "${pkgs.unified-remote}/bin/remotes/" "${remotesPath}"
+          urserver \
+            --daemon \
+            --pidfile "${cfg.stateDir}"/pid \
+            --remotes "${remotesPath}"
+        '';
+      };
+
+    })
+
+    (mkIf cfg.openFirewall {
+      networking.firewall.allowedTCPPorts = [ cfg.remotesPort cfg.webPort ];
+      networking.firewall.allowedUDPPorts = [ cfg.remotesPort cfg.discoveryPort ];
+    })
+
+    ];
+
+}
diff --git a/nixos/tests/unified-remote.nix b/nixos/tests/unified-remote.nix
new file mode 100644
index 000000000000..6bb1512ac3cb
--- /dev/null
+++ b/nixos/tests/unified-remote.nix
@@ -0,0 +1,32 @@
+import ./make-test.nix {
+  name = "unified-remote";
+
+  nodes = {
+    server = { pkgs, ... }:
+    {
+      networking.firewall.enable = true;
+      nixpkgs.config.allowUnfree = true;
+      services.unified-remote.enable = true;
+      services.unified-remote.openFirewall = true;
+    };
+    client = { pkgs, ... }:
+    {
+    };
+  };
+
+  testScript = { nodes, ... }:
+    let cfg = nodes.server.config.services.unified-remote;
+        inherit (builtins) toString;
+    in
+    ''
+      $server->waitForUnit('network-online.target');
+      $server->waitForUnit('unified-remote.service');
+      $client->waitForUnit('multi-user.target');
+      $server->waitForUnit('network-online.target');
+      $client->succeed('nc -w 1 -z server ${toString cfg.remotesPort}');
+      $client->succeed('nc -w 1 -z -u server ${toString cfg.remotesPort}');
+      $client->succeed('nc -w 1 -z server ${toString cfg.webPort}');
+      $client->succeed('nc -w 1 -z -u server ${toString cfg.discoveryPort}');
+      $client->succeed('curl --connect-timeout 1 http://server:${toString cfg.webPort}/web');
+    '';
+}
