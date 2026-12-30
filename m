From: "jack" <jack@non.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/rktpb: init module
Date: Wed, 30 Dec 2026 09:28:52 +0000
Message-ID: <609355.patch.8f83b54f3958@nixpkgs.nixlore.dev>
In-Reply-To: <609355@nixpkgs.nixlore.dev>
References: <609355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609355/commits/8f83b54f3958f36cb27d8325beed8bbe70c21db9
X-GitHub-Login: JackeyDragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230092852.lfqaTTWqzzsHZzMd7hVgZqPcpT6LJskXRIN8VtvUGAE@z>

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/rktpb.nix     | 91 +++++++++++++++++++
 3 files changed, 94 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/rktpb.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..c35f771fb71a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -30,6 +30,8 @@
 
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [rktpb](https://github.com/SergioBenitez/rktpb), a self-hosted pastebin powered by Rocket. Available as [services.rktpb](#opt-services.rktpb.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..60e260b079aa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1880,6 +1880,7 @@
   ./services/web-apps/remark42.nix
   ./services/web-apps/reposilite.nix
   ./services/web-apps/rimgo.nix
+  ./services/web-apps/rktpb.nix
   ./services/web-apps/romm.nix
   ./services/web-apps/rss-bridge.nix
   ./services/web-apps/rsshub.nix
diff --git a/nixos/modules/services/web-apps/rktpb.nix b/nixos/modules/services/web-apps/rktpb.nix
new file mode 100644
index 000000000000..a7fc5c02292d
--- /dev/null
+++ b/nixos/modules/services/web-apps/rktpb.nix
@@ -0,0 +1,91 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.rktpb;
+  uploadDir = "/var/lib/rktpb";
+  defaultPort = 6900;
+  defaultIp = "127.0.0.1";
+  defaultUrl = "http://127.0.0.1:6900";
+in
+{
+  meta.maintainers = with lib.maintainers; [ JackeyDragon ];
+
+  options.services.rktpb = {
+    enable = lib.mkEnableOption "the rktpb pastebin service";
+
+    ip = lib.mkOption {
+      type = lib.types.str;
+      default = defaultIp;
+      description = "IP address on which rktpb listens. Defaults to ${defaultIp}.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = defaultPort;
+      description = "Port on which rktpb listens. Defaults to ${toString defaultPort}.";
+    };
+
+    url = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUrl;
+      description = ''
+        Public URL used to generate paste links. Defaults to ${defaultUrl}.
+        Changing `services.rktpb.port` does not update this URL automatically.
+        Set it to the address and port clients use to reach the service.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the configured TCP port in the firewall.";
+    };
+
+    package = lib.mkPackageOption pkgs "rktpb" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ cfg.port ] else [ ];
+
+    systemd.services.rktpb = {
+      description = "rktpb service";
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        PASTE_ADDRESS = cfg.ip;
+        PASTE_PORT = lib.toString cfg.port;
+        PASTE_SERVER_URL = cfg.url;
+        PASTE_UPLOAD_DIR = uploadDir;
+
+        PASTE_ID_LENGTH = "8";
+        PASTE_MAX_AGE = "30 days";
+        PASTE_CLI_COLORS = "false";
+      };
+
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        WorkingDirectory = "${cfg.package}/share/rktpb";
+
+        DynamicUser = true;
+        StateDirectory = "rktpb";
+        StateDirectoryMode = "0700";
+        UMask = "0077";
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+      };
+    };
+  };
+}
