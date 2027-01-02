From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/spliit: init module
Date: Sat, 02 Jan 2027 08:10:57 +0000
Message-ID: <610483.patch.23b21865fccc@nixpkgs.nixlore.dev>
In-Reply-To: <610483@nixpkgs.nixlore.dev>
References: <610483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610483/commits/23b21865fccc8fb293625237e9aee5a4cf7e91d3
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/web-apps/spliit.nix | 233 +++++++++++++++++++++
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/spliit.nix                     |  83 ++++++++
 pkgs/by-name/sp/spliit/package.nix         |   2 +
 5 files changed, 320 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/spliit.nix
 create mode 100644 nixos/tests/spliit.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 984b82b90359..8d98c719b857 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1896,6 +1896,7 @@
   ./services/web-apps/snips-sh.nix
   ./services/web-apps/sogo.nix
   ./services/web-apps/speedtest-tracker.nix
+  ./services/web-apps/spliit.nix
   ./services/web-apps/sshwifty.nix
   ./services/web-apps/sstorytime.nix
   ./services/web-apps/stash.nix
diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
new file mode 100644
index 000000000000..f11984c046ee
--- /dev/null
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -0,0 +1,233 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.spliit;
+
+  localDatabaseUrl = "postgresql://spliit@localhost/spliit?host=/run/postgresql";
+
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then lib.boolToString value else toString value
+  ) (lib.filterAttrs (_: value: value != null) cfg.settings);
+
+  environmentFiles = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+
+  # IPv6 addresses have to be bracketed in URLs.
+  host =
+    if lib.hasInfix ":" cfg.settings.HOSTNAME then
+      "[${cfg.settings.HOSTNAME}]"
+    else
+      cfg.settings.HOSTNAME;
+
+  mkDatabaseUrlOption =
+    description:
+    lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = if cfg.database.createLocally then localDatabaseUrl else null;
+      defaultText = lib.literalExpression ''
+        if config.services.spliit.database.createLocally then "${localDatabaseUrl}" else null
+      '';
+      example = "postgresql://spliit@db.example.com/spliit";
+      description = ''
+        ${description}
+        Use [](#opt-services.spliit.environmentFile) instead if it contains a password.
+      '';
+    };
+in
+{
+  options.services.spliit = {
+    enable = lib.mkEnableOption "Spliit, a web application for sharing expenses";
+
+    package = lib.mkPackageOption pkgs "spliit" { };
+
+    database.createLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to create a local PostgreSQL database and user, both named `spliit`.
+        The connection uses a unix socket and peer authentication.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/spliit.env";
+      description = ''
+        File with environment variables in the format of {manpage}`systemd.exec(5)`, for
+        secrets such as `S3_UPLOAD_SECRET`, `OPENAI_API_KEY` and `CRON_SECRET`.
+        It takes precedence over [](#opt-services.spliit.settings).
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (
+            nullOr (oneOf [
+              bool
+              int
+              str
+            ])
+          );
+
+        options = {
+          ENABLE_GROUP_DELETION = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether users can delete groups. Deleted groups can be restored for 30 days,
+              after which a daily timer purges them. Requires `CRON_SECRET` to be set in
+              [](#opt-services.spliit.environmentFile).
+            '';
+          };
+
+          HOSTNAME = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+            description = "Address to listen on.";
+          };
+
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3000;
+            description = "Port to listen on.";
+          };
+
+          POSTGRES_PRISMA_URL = mkDatabaseUrlOption "PostgreSQL connection string used by the application.";
+
+          POSTGRES_URL_NON_POOLING = mkDatabaseUrlOption ''
+            PostgreSQL connection string used for database migrations.
+            Only differs from `POSTGRES_PRISMA_URL` if that one goes through a connection pooler.
+          '';
+        };
+      };
+      default = { };
+      example = {
+        BASE_URL = "https://spliit.example.com";
+        DEFAULT_CURRENCY_CODE = "CAD";
+      };
+      description = ''
+        Environment variables for Spliit, see
+        <https://github.com/spliit-app/spliit#configuration> for the available ones.
+        These are world-readable in the Nix store, so put secrets in
+        [](#opt-services.spliit.environmentFile) instead.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.postgresql = lib.mkIf cfg.database.createLocally {
+      enable = true;
+      ensureDatabases = [ "spliit" ];
+      ensureUsers = [
+        {
+          name = "spliit";
+          ensureDBOwnership = true;
+        }
+      ];
+    };
+
+    systemd.services.spliit = {
+      description = "Spliit expense sharing web application";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ lib.optional cfg.database.createLocally "postgresql.target";
+      requires = lib.optional cfg.database.createLocally "postgresql.target";
+
+      inherit environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = environmentFiles;
+        Restart = "on-failure";
+        RestartSec = 5;
+        # Node.js exits with 128 + SIGTERM when stopped.
+        SuccessExitStatus = 143;
+
+        DynamicUser = true;
+        User = "spliit";
+        CacheDirectory = "spliit";
+        CacheDirectoryMode = "0700";
+        UMask = "0077";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          # Used by Node.js to enumerate network interfaces.
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+      };
+    };
+
+    systemd.services.spliit-purge = lib.mkIf cfg.settings.ENABLE_GROUP_DELETION {
+      description = "Purge deleted Spliit groups";
+      requisite = [ "spliit.service" ];
+      after = [ "spliit.service" ];
+      inherit environment;
+
+      # The header is passed through stdin to keep the secret out of the process list.
+      script = ''
+        echo "Authorization: Bearer $CRON_SECRET" | ${lib.getExe pkgs.curl} \
+          --silent --show-error --fail-with-body --header @- \
+          --retry 10 --retry-delay 5 --retry-connrefused \
+          "http://${host}:$PORT/api/cron/purge-deleted-groups"
+      '';
+
+      serviceConfig = {
+        Type = "oneshot";
+        EnvironmentFile = environmentFiles;
+        DynamicUser = true;
+        CapabilityBoundingSet = "";
+        PrivateDevices = true;
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+      };
+    };
+
+    systemd.timers.spliit-purge = lib.mkIf cfg.settings.ENABLE_GROUP_DELETION {
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnCalendar = "daily";
+        RandomizedDelaySec = "1h";
+        Persistent = true;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ n3tcat ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b884ac60b3b6..eca72683b59e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1757,6 +1757,7 @@ in
   speedtest-tracker = runTest ./speedtest-tracker.nix;
   spiped = runTest ./spiped.nix;
   spire = runTest ./spire.nix;
+  spliit = runTest ./spliit.nix;
   sqlite3-to-mysql = runTest ./sqlite3-to-mysql.nix;
   squid = runTest ./squid.nix;
   ssh-agent-auth = runTest ./ssh-agent-auth.nix;
diff --git a/nixos/tests/spliit.nix b/nixos/tests/spliit.nix
new file mode 100644
index 000000000000..1744b362cf44
--- /dev/null
+++ b/nixos/tests/spliit.nix
@@ -0,0 +1,83 @@
+{ lib, ... }:
+{
+  name = "spliit";
+  meta.maintainers = with lib.maintainers; [ n3tcat ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.spliit = {
+        enable = true;
+        settings = {
+          BASE_URL = "http://spliit.example.com";
+          ENABLE_GROUP_DELETION = true;
+        };
+        environmentFile = pkgs.writeText "spliit.env" ''
+          CRON_SECRET=secret
+        '';
+      };
+    };
+
+  testScript = ''
+    import json
+
+    url = "http://localhost:3000"
+
+
+    def trpc(procedure, args):
+        res = machine.succeed(f"curl -sSf {args} '{url}/api/trpc/{procedure}'")
+        return json.loads(res)["result"]["data"]["json"]
+
+
+    machine.wait_for_unit("spliit.service")
+    machine.wait_until_succeeds(f"curl -sSf {url}/api/health/readiness")
+
+    with subtest("settings are applied at run time"):
+        machine.succeed(f"curl -sSf {url}/robots.txt | grep -F http://spliit.example.com")
+
+    with subtest("groups can be created and persist"):
+        group = {
+            "name": "Road trip",
+            "currency": "$",
+            "currencyCode": "USD",
+            "participants": [{"name": "Alice"}, {"name": "Bob"}],
+        }
+        body = json.dumps({"json": {"groupFormValues": group}})
+        group_id = trpc("groups.create", f"--json '{body}'")["groupId"]
+
+        machine.systemctl("restart spliit.service")
+        machine.wait_until_succeeds(f"curl -sSf {url}/api/health/readiness")
+
+        query = json.dumps({"json": {"groupId": group_id}})
+        res = trpc("groups.get", f"-G --data-urlencode 'input={query}'")
+        assert res["group"]["name"] == "Road trip", res
+        machine.succeed(f"curl -sSfL {url}/groups/{group_id} | grep -F 'Road trip'")
+
+    with subtest("deleted groups are purged by the timer"):
+        machine.succeed("systemctl is-active spliit-purge.timer")
+        body = json.dumps({"json": {"groupId": group_id, "groupName": "Road trip"}})
+        machine.succeed(f"curl -sSf --json '{body}' {url}/api/trpc/groups.delete")
+
+        def sql(query):
+            return machine.succeed(
+                f"sudo -u postgres psql -d spliit -tAc '{query}'"
+            ).strip()
+
+        # Within the grace period, the group is kept.
+        machine.succeed("systemctl start spliit-purge.service")
+        t.assertEqual(sql('SELECT count(*) FROM "Group"'), "1")
+
+        sql('UPDATE "Group" SET "deleteAt" = now() - interval $$1 day$$')
+        machine.succeed("systemctl start spliit-purge.service")
+        t.assertEqual(sql('SELECT count(*) FROM "Group"'), "0")
+
+    with subtest("images are optimized and cached"):
+        machine.succeed(
+            f"curl -sSf -H 'Accept: image/webp' -o /tmp/logo '{url}/_next/image?url=%2Flogo-with-text.png&w=256&q=75'",
+            "head -c 12 /tmp/logo | grep -F WEBP",
+            "test -n \"$(ls -A /var/cache/private/spliit/images)\"",
+        )
+
+    machine.fail("journalctl -u spliit.service | grep -iE 'ENOENT|EROFS|EACCES|failed to'")
+  '';
+}
diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index 1bf9fae663d8..563289d93831 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nix-update-script,
+  nixosTests,
   nodejs,
   npm-lockfile-fix,
   openssl,
@@ -95,6 +96,7 @@ buildNpmPackage (finalAttrs: {
   '';
 
   passthru = {
+    tests = { inherit (nixosTests) spliit; };
     updateScript = nix-update-script { };
   };
 
