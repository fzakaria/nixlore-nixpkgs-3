From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jelu: init module
Date: Mon, 22 Dec 2025 12:55:10 +0000
Message-ID: <473285.patch.f4696406cf1b@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285/commits/f4696406cf1b0e08451cb8ef0687af35c0e6c0d5
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251222125510.R_gmRaaFVipvT9jvoLd3ibuKRljOBfUsVGhe4c02gGk@z>

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/jelu.nix      | 283 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/jelu.nix                          |  22 ++
 5 files changed, 309 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/jelu.nix
 create mode 100644 nixos/tests/jelu.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 5cc895c79330..a36a2a0be5a9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -32,6 +32,8 @@
 
 - [openGym](https://github.com/DuarteSantos8/openGym), a self-hosted workout tracker with a web app for logging gym routines and workouts. Available as [services.opengym](#opt-services.opengym.enable).
 
+- [Jelu](https://github.com/bayang/jelu), a self-hosted book tracking application. Available as [services.jelu](#opt-services.jelu.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cec0b41d2ca9..cdc766c252a4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1794,6 +1794,7 @@
   ./services/web-apps/invidious.nix
   ./services/web-apps/invoiceplane.nix
   ./services/web-apps/isso.nix
+  ./services/web-apps/jelu.nix
   ./services/web-apps/jirafeau.nix
   ./services/web-apps/jitsi-meet.nix
   ./services/web-apps/kanboard.nix
diff --git a/nixos/modules/services/web-apps/jelu.nix b/nixos/modules/services/web-apps/jelu.nix
new file mode 100644
index 000000000000..8eb619c48627
--- /dev/null
+++ b/nixos/modules/services/web-apps/jelu.nix
@@ -0,0 +1,283 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.jelu;
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "application.yml" cfg.settings;
+in
+{
+  options.services.jelu = {
+    enable = lib.mkEnableOption "Jelu book tracking service";
+
+    package = lib.mkPackageOption pkgs "jelu" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "jelu";
+      description = "User account under which Jelu runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "jelu";
+      description = "Group under which Jelu runs.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/jelu";
+      description = "Directory to store Jelu database and files.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports in the firewall for Jelu.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 11111;
+      description = "Port on which Jelu listens.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        File containing environment variables to be passed to the Jelu service.
+        Useful for passing secrets like `SPRING_DATASOURCE_PASSWORD` or LDAP credentials.
+      '';
+    };
+
+    calibreSupport = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enable Calibre metadata fetching support.
+        Note: This pulls in the full Calibre package which is large.
+      '';
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Configuration for Jelu, written to `application.yml`.
+        Refer to the [upstream documentation](https://bayang.github.io/jelu-web/)
+        for available options.
+      '';
+      default = { };
+      example = lib.literalExpression ''
+        {
+          jelu.cors.allowed-origins = [ "https://jelu.example.com" ];
+        }
+      '';
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          server.port = lib.mkOption {
+            type = lib.types.port;
+            default = cfg.port;
+            defaultText = lib.literalExpression "config.services.jelu.port";
+            description = "Port Jelu listens on.";
+          };
+
+          jelu = {
+            database.path = lib.mkOption {
+              type = lib.types.str;
+              default = "${cfg.dataDir}/database";
+              defaultText = lib.literalExpression ''
+                "''${config.services.jelu.dataDir}/database"
+              '';
+              description = "Path to the Jelu database directory.";
+            };
+
+            files = {
+              images = lib.mkOption {
+                type = lib.types.str;
+                default = "${cfg.dataDir}/files/images";
+                defaultText = lib.literalExpression ''
+                  "''${config.services.jelu.dataDir}/files/images"
+                '';
+                description = "Path to the Jelu images directory.";
+              };
+              imports = lib.mkOption {
+                type = lib.types.str;
+                default = "${cfg.dataDir}/files/imports";
+                defaultText = lib.literalExpression ''
+                  "''${config.services.jelu.dataDir}/files/imports"
+                '';
+                description = "Path to the Jelu imports directory.";
+              };
+            };
+
+            session.duration = lib.mkOption {
+              type = lib.types.int;
+              default = 604800;
+              description = "Session duration in seconds.";
+            };
+
+            cors.allowed-origins = lib.mkOption {
+              type = lib.types.listOf lib.types.str;
+              default = [ "http://localhost:${toString cfg.settings.server.port}" ];
+              defaultText = lib.literalExpression ''
+                [ "http://localhost:''${toString config.services.jelu.settings.server.port}" ]
+              '';
+              description = "List of CORS allowed origins.";
+            };
+          };
+
+          spring = {
+            datasource = {
+              driver-class-name = lib.mkOption {
+                type = lib.types.str;
+                default = "org.sqlite.JDBC";
+                description = "JDBC driver class name.";
+              };
+
+              username = lib.mkOption {
+                type = lib.types.str;
+                default = "jelu_user";
+                description = "Database username.";
+              };
+
+              password = lib.mkOption {
+                type = lib.types.str;
+                default = "mypass1234";
+                description = ''
+                  Database password. This is the upstream default for SQLite and
+                  is effectively unused for local SQLite databases.
+                  For production use, consider setting this via
+                  {option}`services.jelu.environmentFile` using `SPRING_DATASOURCE_PASSWORD`.
+                '';
+              };
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.jelu.settings = lib.mkIf cfg.calibreSupport {
+      jelu.metadata.calibre.path = "${pkgs.calibre}/bin/fetch-ebook-metadata";
+    };
+
+    users.users = lib.mkIf (cfg.user == "jelu") {
+      jelu = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+        createHome = true;
+        description = "Jelu service user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "jelu") {
+      jelu = { };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.server.port ];
+
+    systemd.tmpfiles.settings."10-jelu" = {
+      "${cfg.settings.jelu.database.path}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.dataDir}/files".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.settings.jelu.files.images}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+      "${cfg.settings.jelu.files.imports}".d = {
+        user = cfg.user;
+        group = cfg.group;
+        mode = "0750";
+      };
+    };
+
+    systemd.services.jelu = {
+      description = "Jelu book tracking service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        HOME = cfg.dataDir;
+        SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";
+      }
+      // lib.optionalAttrs cfg.calibreSupport {
+        QTWEBENGINE_DISABLE_SANDBOX = "1";
+        QT_QPA_PLATFORM = "offscreen";
+        QTWEBENGINE_CHROMIUM_FLAGS = "--disable-gpu";
+        XDG_CONFIG_HOME = "${cfg.dataDir}/.config";
+        XDG_CACHE_HOME = "${cfg.dataDir}/.cache";
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "jelu";
+        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.dataDir;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = "${lib.getExe cfg.package} --spring.config.additional-location=file:${configFile}";
+        Restart = "on-failure";
+        RestartSec = "10s";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ cfg.dataDir ];
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # Java requires this to be false due to JIT
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        ProtectClock = true;
+        SystemCallArchitectures = "native";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        RemoveIPC = true;
+        UMask = "0077";
+        SystemCallFilter = [
+          "~@clock"
+          "~@cpu-emulation"
+          "~@debug"
+          "~@module"
+          "~@mount"
+          "~@obsolete"
+          "~@raw-io"
+          "~@reboot"
+          "~@swap"
+        ];
+      };
+    };
+
+    meta = {
+      maintainers = with lib.maintainers; [ m0streng0 ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..3cad7a864d97 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -947,6 +947,7 @@ in
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
   jellystat = runTest ./jellystat.nix;
+  jelu = runTest ./jelu.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
diff --git a/nixos/tests/jelu.nix b/nixos/tests/jelu.nix
new file mode 100644
index 000000000000..24e38a963646
--- /dev/null
+++ b/nixos/tests/jelu.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+{
+  name = "jelu";
+  meta.maintainers = with lib.maintainers; [ m0streng0 ];
+
+  containers.machine = {
+    services.jelu = {
+      enable = true;
+      openFirewall = true;
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("jelu.service")
+    machine.wait_for_open_port(11111)
+
+    machine.wait_until_succeeds("curl -fsS http://localhost:11111/ | grep -F '<title>Jelu</title>'")
+    machine.succeed("curl -fsS http://localhost:11111/sw.js | grep -F 'workbox'")
+    machine.succeed("test -s /var/lib/jelu/database/jelu.db")
+  '';
+}
