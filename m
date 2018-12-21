From: "Jeremy Apthorp" <nornagon@nornagon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: add service
Date: Fri, 21 Dec 2018 18:41:08 +0000
Message-ID: <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
In-Reply-To: <52638@nixpkgs.nixlore.dev>
References: <52638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52638/commits/c29854b49dbd3b845e4303abbe4af870f0c616aa
X-GitHub-Login: nornagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/miniflux.nix | 113 +++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/miniflux.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8fda7ee0b0a9..c9d9c4819db3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -711,6 +711,7 @@
   ./services/web-apps/codimd.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/mattermost.nix
+  ./services/web-apps/miniflux.nix
   ./services/web-apps/nextcloud.nix
   ./services/web-apps/nexus.nix
   ./services/web-apps/pgpkeyserver-lite.nix
diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
new file mode 100644
index 000000000000..7556e4d6fe1b
--- /dev/null
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -0,0 +1,113 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+let
+  cfg = config.services.miniflux;
+
+  dbUser = "miniflux";
+  dbPassword = "miniflux";
+  dbHost = "localhost";
+  dbName = "miniflux";
+in
+
+{
+  options = {
+    services.miniflux = {
+      enable = mkEnableOption "miniflux";
+      package = mkOption {
+        type = types.package;
+        default = pkgs.miniflux;
+        defaultText = "pkgs.miniflux";
+        description = "Which miniflux package to use.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "miniflux";
+        example = "miniflux";
+        description = ''
+          User account under which miniflux runs.
+        '';
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "miniflux";
+        example = "miniflux";
+        description = ''
+          User group under which miniflux runs.
+        '';
+      };
+
+      listenAddress = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = ''
+          The host the daemon will listen on.
+        '';
+      };
+
+      listenPort = mkOption  {
+        type = types.int;
+        default = 8080;
+        example = "8080";
+        description = ''
+          The port the daemon will listen on.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.postgresql.enable = mkDefault true;
+
+    users = {
+      users.miniflux = {
+        name = cfg.user;
+        group = cfg.group;
+        description = "miniflux service user";
+        isSystemUser = true;
+        createHome = false;
+      };
+      groups.miniflux = {
+        name = cfg.group;
+      };
+    };
+
+    systemd.services.miniflux = let
+      configFile = pkgs.writeText "miniflux.conf" ''
+        LISTEN_ADDR=${cfg.listenAddress}:${toString cfg.listenPort}
+        DATABASE_URL="postgresql://${dbUser}:${dbPassword}@${dbHost}/${dbName}?sslmode=disable"
+        RUN_MIGRATIONS=1
+      '';
+    in {
+      description = "Miniflux service";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "postgresql.service" ];
+      after = [ "network.target" "postgresql.service" ];
+
+      serviceConfig = {
+        PermissionsStartOnly = true;
+        Type = "simple";
+        PrivateTmp = false;
+        ExecStart = "${cfg.package}/bin/miniflux";
+        EnvironmentFile = configFile;
+        User = cfg.user;
+      };
+
+      preStart = let
+        pgsu = "${pkgs.sudo}/bin/sudo -u ${config.services.postgresql.superUser}";
+        pgbin = "${config.services.postgresql.package}/bin";
+      in ''
+        db_exists() {
+          [ "$(${pgsu} ${pgbin}/psql -Atc "select 1 from pg_database where datname='$1'")" == "1" ]
+        }
+        if ! db_exists "${dbName}"; then
+          ${pgsu} ${pgbin}/psql postgres -c "CREATE ROLE ${dbUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${dbPassword}'"
+          ${pgsu} ${pgbin}/createdb --owner "${dbUser}" "${dbName}"
+          ${pgsu} ${pgbin}/psql "${dbName}" -c "CREATE EXTENSION IF NOT EXISTS hstore"
+        fi
+      '';
+    };
+  };
+}
