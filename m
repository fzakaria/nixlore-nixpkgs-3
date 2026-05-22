From: "Tom Hesse" <contact@tomhesse.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/musivault: init module
Date: Fri, 22 May 2026 17:01:49 +0000
Message-ID: <523085.patch.41c03ede25c9@nixpkgs.nixlore.dev>
In-Reply-To: <523085@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085/commits/41c03ede25c9b4d6e5645d36a9976c2f53229a65
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude-opus-4-6)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/musivault.nix | 192 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/musivault.nix                     |  52 +++++
 5 files changed, 248 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/musivault.nix
 create mode 100644 nixos/tests/musivault.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index c0771dd18501..bfc5967b7a17 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..34952319ab8b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1829,6 +1829,7 @@
   ./services/web-apps/monica.nix
   ./services/web-apps/moodle.nix
   ./services/web-apps/movim.nix
+  ./services/web-apps/musivault.nix
   ./services/web-apps/netbox.nix
   ./services/web-apps/nextcloud-notify_push.nix
   ./services/web-apps/nextcloud-whiteboard-server.nix
diff --git a/nixos/modules/services/web-apps/musivault.nix b/nixos/modules/services/web-apps/musivault.nix
new file mode 100644
index 000000000000..dd77d0723864
--- /dev/null
+++ b/nixos/modules/services/web-apps/musivault.nix
@@ -0,0 +1,192 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.musivault;
+  isCustomDataDir = cfg.dataDir != "/var/lib/musivault";
+in
+{
+  options.services.musivault = {
+    enable = lib.mkEnableOption "Musivault, a web application to catalog and explore your vinyl and CD collection";
+
+    package = lib.mkPackageOption pkgs "musivault" { };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/musivault";
+      description = ''
+        The directory where Musivault stores its state files (uploads, logs).
+
+        Note: A bind mount will be used to mount the directory at the expected location
+        if a different value than `/var/lib/musivault` is used.
+      '';
+    };
+
+    enableLocalDB = lib.mkEnableOption "a local MongoDB instance";
+
+    mongodbPackage = lib.mkPackageOption pkgs "mongodb-ce" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5001;
+      description = "The port the Musivault backend listens on.";
+    };
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      description = "The address the Musivault backend binds to.";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        DISCOGS_KEY = "your_discogs_key";
+        CORS_ORIGINS = "https://musivault.example.com";
+      };
+      description = ''
+        Environment variables to set for the Musivault backend.
+        Secrets should be specified using {option}`environmentFiles`.
+        Refer to the [Musivault documentation](https://github.com/Jeanball/Musivault)
+        for available options.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/musivault.env" ];
+      description = ''
+        Files to load environment variables from. Loaded variables override
+        values set in {option}`environment`. Use this for secrets such as
+        `SESSION_SECRET`, `JWT_SECRET`, `DISCOGS_SECRET`, `DISCOGS_KEY`,
+        `ENCRYPTION_KEY`, and `TICKETMASTER_API_KEY`.
+      '';
+    };
+
+    nginxVirtualHost = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        If set, creates an nginx virtual host serving the Musivault frontend
+        and proxying API requests to the backend. Should be the domain name
+        without protocol prefix.
+      '';
+      example = "musivault.example.com";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.mongodb = lib.mkIf cfg.enableLocalDB {
+      enable = true;
+      package = cfg.mongodbPackage;
+    };
+
+    systemd.services.musivault = {
+      description = "Musivault server";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optionals cfg.enableLocalDB [ "mongodb.service" ];
+      requires = lib.optionals cfg.enableLocalDB [ "mongodb.service" ];
+
+      environment = {
+        PORT = toString cfg.port;
+        HOST = cfg.host;
+        APP_VERSION = cfg.package.version;
+        COMMIT_SHA = cfg.package.src.rev;
+        MONGO_URI = lib.mkDefault (if cfg.enableLocalDB then "mongodb://localhost:27017/musivault" else "");
+      }
+      // cfg.environment;
+
+      preStart = ''
+        mkdir -p /var/lib/musivault/uploads/covers
+        mkdir -p /var/lib/musivault/logs/imports
+        mkdir -p /var/lib/musivault/logs/audits
+      '';
+
+      unitConfig.RequiresMountsFor = [ "/var/lib/private/musivault" ];
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        DynamicUser = true;
+        StateDirectory = "musivault";
+        WorkingDirectory = "/var/lib/musivault";
+        EnvironmentFile = cfg.environmentFiles;
+        Restart = "on-failure";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "@pkey"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    systemd.tmpfiles.settings."10-musivault".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
+      user = "root";
+      group = "root";
+      mode = "0700";
+    };
+
+    systemd.mounts = lib.optional isCustomDataDir {
+      what = cfg.dataDir;
+      where = "/var/lib/private/musivault";
+      options = "bind";
+      wantedBy = [ "local-fs.target" ];
+    };
+
+    services.nginx = lib.mkIf (cfg.nginxVirtualHost != null) {
+      enable = true;
+      virtualHosts.${cfg.nginxVirtualHost} = {
+        root = "${cfg.package}/share/musivault";
+        locations."/" = {
+          tryFiles = "$uri $uri/ /index.html";
+          extraConfig = ''
+            add_header X-Frame-Options "SAMEORIGIN";
+            add_header X-Content-Type-Options "nosniff";
+          '';
+        };
+        locations."/api/" = {
+          proxyPass = "http://${cfg.host}:${toString cfg.port}";
+          recommendedProxySettings = true;
+        };
+        locations."/uploads/" = {
+          proxyPass = "http://${cfg.host}:${toString cfg.port}";
+          recommendedProxySettings = true;
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ tomhesse ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..0dd1f8f9c894 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1203,6 +1203,7 @@ in
   # aarch64 machine..
   musescore = runTestOn [ "x86_64-linux" ] ./musescore.nix;
   music-assistant = runTest ./music-assistant.nix;
+  musivault = runTest ./musivault.nix;
   mutableUsers = runTest ./mutable-users.nix;
   mycelium = runTest ./mycelium;
   mympd = runTest ./mympd.nix;
diff --git a/nixos/tests/musivault.nix b/nixos/tests/musivault.nix
new file mode 100644
index 000000000000..a4a2d3f5e605
--- /dev/null
+++ b/nixos/tests/musivault.nix
@@ -0,0 +1,52 @@
+{ lib, ... }:
+
+{
+  name = "musivault";
+
+  nodes = {
+    machine =
+      { pkgs, ... }:
+      {
+        services.musivault = {
+          enable = true;
+          enableLocalDB = true;
+          environment = {
+            SESSION_SECRET = "test_session_secret";
+            JWT_SECRET = "test_jwt_secret";
+            DISCOGS_KEY = "test_key";
+            DISCOGS_SECRET = "test_secret";
+          };
+        };
+        specialisation.customDataDir.configuration.services.musivault.dataDir = "/srv/musivault";
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      def wait_for_musivault():
+        machine.wait_for_unit("musivault.service")
+        machine.wait_for_open_port(5001)
+
+      with subtest("Musivault listens on localhost only"):
+        machine.start()
+        wait_for_musivault()
+        machine.succeed("ss -tlnH 'sport = :5001' | grep -F '127.0.0.1:5001'")
+        machine.fail("ss -tlnH 'sport = :5001' | grep -vF '127.0.0.1:5001'")
+
+      with subtest("Musivault's state moves to a custom data directory"):
+        machine.succeed("systemctl stop musivault.service")
+        machine.succeed("mv /var/lib/private/musivault /srv/musivault")
+        machine.succeed("${nodes.machine.system.build.toplevel}/specialisation/customDataDir/bin/switch-to-configuration test")
+        machine.succeed("systemctl start musivault.service")
+        wait_for_musivault()
+        machine.succeed("findmnt --noheadings --output SOURCE --mountpoint /var/lib/private/musivault | grep -F '[/srv/musivault]'")
+        machine.succeed("test -d /srv/musivault/uploads/covers")
+
+      with subtest("Musivault requires its bind mount"):
+        machine.succeed("systemctl stop var-lib-private-musivault.mount")
+        machine.fail("systemctl is-active musivault.service")
+    '';
+
+  meta.maintainers = with lib.maintainers; [ tomhesse ];
+}
