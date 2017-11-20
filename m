From: "Kjetil Orbekk" <kjetil.orbekk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/shiny-server: add module to run R Shiny apps
Date: Mon, 20 Nov 2017 20:13:06 +0000
Message-ID: <31872.patch.5a794a4abc79@nixpkgs.nixlore.dev>
In-Reply-To: <31872@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872/commits/5a794a4abc79d350346432653020c967497c84cc
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 nixos/modules/module-list.nix                 |   5 +-
 .../services/web-apps/shiny-server.nix        | 140 ++++++++++++++++++
 3 files changed, 145 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/shiny-server.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index c10b5a0ec932..08ef0ec105b3 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -301,6 +301,7 @@
       pykms = 282;
       kodi = 283;
       restya-board = 284;
+      shiny = 285;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -570,6 +571,7 @@
       pykms = 282;
       kodi = 283;
       restya-board = 284;
+      shiny = 285;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5f5ebae891f2..0a6dd6cc56ff 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -613,10 +613,11 @@
   ./services/web-apps/pgpkeyserver-lite.nix
   ./services/web-apps/piwik.nix
   ./services/web-apps/pump.io.nix
+  ./services/web-apps/quassel-webserver.nix
   ./services/web-apps/restya-board.nix
-  ./services/web-apps/tt-rss.nix
   ./services/web-apps/selfoss.nix
-  ./services/web-apps/quassel-webserver.nix
+  ./services/web-apps/shiny-server.nix
+  ./services/web-apps/tt-rss.nix
   ./services/web-servers/apache-httpd/default.nix
   ./services/web-servers/caddy.nix
   ./services/web-servers/fcgiwrap.nix
diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
new file mode 100644
index 000000000000..afd3d143deb5
--- /dev/null
+++ b/nixos/modules/services/web-apps/shiny-server.nix
@@ -0,0 +1,140 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.shiny-server;
+
+  generatedConfig = pkgs.writeText "shiny-server.conf" ''
+    run_as ${cfg.user};
+    server {
+      listen ${toString cfg.port};
+      location / {
+        site_dir ${cfg.siteDir};
+        log_dir ${cfg.logDir};
+        bookmark_state_dir ${cfg.stateDir};
+        directory_index ${boolToString cfg.directoryIndex};
+        ${cfg.extraRootLocationConfig}
+      }
+    }
+    ${cfg.extraConfig}
+  '';
+in
+{
+  options = {
+    services.shiny-server = {
+      enable = mkEnableOption "Enable server to host R Shiny applications.";
+
+      package = mkOption {
+        default = pkgs.shiny-server.override {
+          extraRPackages = cfg.extraPackages;
+        };
+        defaultText = ''pkgs.shiny-server.override {
+          extraRPackages = cfg.extraPackages;
+        };
+        '';
+        description = "Shiny Server package";
+      };
+
+      extraPackages = mkOption {
+        default = [];
+        example = literalExample "with pkgs.rPackages; [ ggplot2 data_table ];";
+        description = ''
+          Extra packages to include in the rWrapper used by shiny-server.
+          Use this to enable additional R packages.
+        '';
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 3838;
+        description = ''
+          Port number Shiny Server will be listening to.
+        '';
+      };
+
+      directoryIndex = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Whether directory content is displayed";
+      };
+
+      user = mkOption {
+        default = "shiny";
+        description = "User to run Shiny Server as";
+      };
+
+      siteDir = mkOption {
+        type = types.path;
+        default = "${cfg.package}/shiny-server/samples";
+        defaultText = "\${cfg.package}/shiny-server/samples";
+        description = "Directory containing shiny apps to serve";
+      };
+      logDir = mkOption {
+        type = types.path;
+        default = "/var/lib/shiny/log";
+        description = "Directory to write server logs";
+      };
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/shiny/state";
+        description = "Directory to store server state (bookmarks)";
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra lines to be added to the generated configuration file.
+        '';
+      };
+      extraRootLocationConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra lines to be added inside 'location /' in the generated
+          configuration file.
+        '';
+      };
+
+      configFile = mkOption {
+        type = types.path;
+        default = generatedConfig;
+        defaultText = "generatedConfig";
+        description = ''
+          Overridable configuration file. Defaults is the one generated.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users.shiny = optionalAttrs (cfg.user == "shiny") {
+      name = cfg.user;
+      uid = config.ids.uids.shiny;
+      group = cfg.user;
+      description = "Shiny Server user";
+    };
+    users.groups.shiny = optionalAttrs (cfg.user == "shiny") {
+      name = cfg.user;
+      gid = config.ids.gids.shiny;
+    };
+
+    systemd.services.shiny-server = {
+      description = "Shiny Application Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = ''
+        mkdir -p ${cfg.stateDir} ${cfg.logDir}
+        chown ${cfg.user} ${cfg.stateDir} ${cfg.logDir}
+      '';
+
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/shiny-server ${cfg.configFile}";
+        User = cfg.user;
+        PermissionsStartOnly = true;
+      };
+    };
+  };
+}
