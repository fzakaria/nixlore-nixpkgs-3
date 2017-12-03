From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dillinger: add module
Date: Sun, 03 Dec 2017 14:07:35 +0000
Message-ID: <32275.patch.ecf9d0240b07@nixpkgs.nixlore.dev>
In-Reply-To: <32275@nixpkgs.nixlore.dev>
References: <32275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32275/commits/ecf9d0240b07db960db4b1fc1aeb09e7a63a045e
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-apps/dillinger.nix | 73 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/dillinger.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1cb51f2c82fa..841531ef57cd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -604,6 +604,7 @@
   ./services/web-apps/atlassian/confluence.nix
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
+  ./services/web-apps/dillinger.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/mattermost.nix
   ./services/web-apps/nixbot.nix
diff --git a/nixos/modules/services/web-apps/dillinger.nix b/nixos/modules/services/web-apps/dillinger.nix
new file mode 100644
index 000000000000..f530dc1310f1
--- /dev/null
+++ b/nixos/modules/services/web-apps/dillinger.nix
@@ -0,0 +1,73 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.dillinger;
+in {
+  options.services.dillinger = {
+    enable = mkEnableOption "dillinger";
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = ''
+        Address dillinger should listen on
+      '';
+    };
+
+    port = mkOption {
+      type = types.int;
+      default = 8080;
+      example = 2342;
+      description = ''
+        Port dillinger should listen on
+      '';
+    };
+
+    user = mkOption {
+      type  = types.nullOr types.str;
+      default = "nobody";
+      example = "root";
+      description = ''
+        User under which the dillinger service runs
+      '';
+    };
+
+    extraEnv = mkOption {
+      type = types.attrsOf types.str;
+      default = {};
+      example = {
+        github_client_id = "YOUR_KEY";
+        github_client_secret = "YOUR_SECRET";
+        github_callback_url= "YOUR_CALLBACK_URL";
+        github_redirect_uri = "YOUR_REDIRECT_URI";
+      };
+      description = ''
+        Extra environment variables that should be set.
+        See the dillinger source repo for additional plugin configuration options
+        (https://github.com/joemccann/dillinger#plugins)
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable rec {
+    systemd.services.dillinger = {
+      description = "dillinger markdown editor";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = mkMerge [{
+        NODE_ENV = "production";
+        BIND_ADDRESS = cfg.listenAddress;
+        PORT = toString cfg.port;
+      } cfg.extraEnv ];
+
+      serviceConfig = {
+        ExecStart = "${pkgs.dillinger}/bin/dillinger";
+        User = cfg.user;
+        RuntimeDirectory = "dillinger";
+      };
+    };
+  };
+}
