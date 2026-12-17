From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/opentodo: init
Date: Thu, 17 Dec 2026 00:44:34 +0000
Message-ID: <603465.patch.622a5e5ea97c@nixpkgs.nixlore.dev>
In-Reply-To: <603465@nixpkgs.nixlore.dev>
References: <603465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603465/commits/622a5e5ea97c569946d8d7b4db65e5d468ef3c07
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/opentodo.nix  | 154 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/opentodo.nix             |  56 +++++++
 5 files changed, 214 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/opentodo.nix
 create mode 100644 nixos/tests/web-apps/opentodo.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9c2436bae5df..d92b67bf907e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [OpenTodo](https://open-todo.app), a self-hosted, offline-first task manager. Available as [services.opentodo](#opt-services.opentodo.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f5f8ca0b7dd7..cd1c76a78b4d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1846,6 +1846,7 @@
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
+  ./services/web-apps/opentodo.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
   ./services/web-apps/outline.nix
diff --git a/nixos/modules/services/web-apps/opentodo.nix b/nixos/modules/services/web-apps/opentodo.nix
new file mode 100644
index 000000000000..7e5af26938f6
--- /dev/null
+++ b/nixos/modules/services/web-apps/opentodo.nix
@@ -0,0 +1,154 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.opentodo;
+
+  environment =
+    lib.mapAttrs (_: v: if lib.isBool v then lib.boolToString v else toString v) cfg.settings
+    // {
+      OPENTODO_DATA_DIR = "/var/lib/opentodo";
+    };
+
+  # The admin subcommands read the data directory and base URL from the
+  # environment, so they run with exactly the service's.
+  manage = pkgs.writeShellApplication {
+    name = "opentodo-manage";
+    text = ''
+      exec ${lib.getExe' config.systemd.package "systemd-run"} \
+        --uid=opentodo \
+        --gid=opentodo \
+        ${lib.escapeShellArgs (lib.mapAttrsToList (k: v: "--setenv=${k}=${v}") environment)} \
+        ${
+          lib.optionalString (
+            cfg.environmentFile != null
+          ) "--property=EnvironmentFile=${lib.escapeShellArg cfg.environmentFile}"
+        } \
+        --pty \
+        --pipe \
+        --wait \
+        --collect \
+        --service-type=exec \
+        --quiet \
+        -- \
+        ${lib.getExe cfg.package} "$@"
+    '';
+  };
+in
+{
+  options.services.opentodo = {
+    enable = lib.mkEnableOption "OpenTodo, a self-hosted task manager";
+
+    package = lib.mkPackageOption pkgs "opentodo" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (oneOf [
+            bool
+            int
+            str
+          ]);
+
+        options.OPENTODO_ADDR = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1:8080";
+          description = "Address the server listens on.";
+        };
+      };
+      default = { };
+      example = {
+        OPENTODO_BASE_URL = "https://todo.example.com";
+        OPENTODO_CALDAV = true;
+      };
+      description = ''
+        `OPENTODO_*` environment variables of the server, listed in the
+        [configuration reference](https://github.com/OpenTodoApp/OpenTodo/blob/main/docs/self-hosting/configuration.md).
+        `OPENTODO_DATA_DIR` is fixed to {file}`/var/lib/opentodo`.
+
+        Values end up in the Nix store; pass secrets through
+        [](#opt-services.opentodo.environmentFile).
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      example = "/run/secrets/opentodo.env";
+      description = ''
+        File with further `OPENTODO_*` variables, in the format of systemd's
+        `EnvironmentFile=`, for secrets such as `OPENTODO_SETUP_TOKEN` or
+        `OPENTODO_OIDC_CLIENT_SECRET`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.opentodo = {
+      isSystemUser = true;
+      group = "opentodo";
+    };
+    users.groups.opentodo = { };
+
+    environment.systemPackages = [ manage ];
+
+    systemd.services.opentodo = {
+      description = "OpenTodo";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      inherit environment;
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        User = "opentodo";
+        Group = "opentodo";
+        StateDirectory = "opentodo";
+        StateDirectoryMode = "0700";
+        # A restore that cannot restart the server in place exits and is
+        # applied on the next start.
+        Restart = "on-failure";
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        RemoveIPC = true;
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = "";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ shrub24 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 87357699ca2c..edb698e695dd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1421,6 +1421,7 @@ in
     (handleTestOn [ "x86_64-linux" ] ./openstack-image.nix { }).userdata or { };
   opentabletdriver = runTest ./opentabletdriver.nix;
   opentelemetry-collector = runTest ./opentelemetry-collector.nix;
+  opentodo = runTest ./web-apps/opentodo.nix;
   opentelemetry-collector-validate = pkgs.callPackage ./opentelemetry-collector-validate.nix {
     inherit evalSystem;
   };
diff --git a/nixos/tests/web-apps/opentodo.nix b/nixos/tests/web-apps/opentodo.nix
new file mode 100644
index 000000000000..318ef5ddedce
--- /dev/null
+++ b/nixos/tests/web-apps/opentodo.nix
@@ -0,0 +1,56 @@
+{ lib, ... }:
+{
+  name = "opentodo";
+  meta.maintainers = with lib.maintainers; [ shrub24 ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.opentodo = {
+        enable = true;
+        settings = {
+          OPENTODO_BASE_URL = "http://127.0.0.1:8080";
+          OPENTODO_BACKUP_DESTINATION = "local";
+        };
+      };
+      environment.systemPackages = [
+        pkgs.jq
+        pkgs.opentodo.websign
+      ];
+    };
+
+  testScript = ''
+    import json
+
+    url = "http://127.0.0.1:8080"
+    api = f"curl --fail --silent --show-error -b /tmp/cookies -c /tmp/cookies -H 'Content-Type: application/json' {url}/api/v1"
+    owner = json.dumps({"email": "owner@example.com", "name": "Owner", "password": "correct horse battery staple"})
+
+    def service(prop):
+      return machine.succeed(f"systemctl show --property={prop} --value opentodo.service").strip()
+
+    machine.wait_for_unit("opentodo.service")
+    machine.wait_until_succeeds(f"curl --fail --silent {url}/healthz")
+
+    with subtest("serves the web app the release signed"):
+      machine.succeed(f"websign verify -require-signed {url}/")
+
+    with subtest("a restore from the web app restarts the server in place"):
+      machine.succeed(f"{api}/auth/register -d '{owner}'")
+      machine.succeed(f"{api}/backups/run -X POST")
+      archive = machine.wait_until_succeeds(f"{api}/backups/archives | jq --exit-status --raw-output '.archives[0].name'").strip()
+      prepare = json.dumps({"source": {"archive": archive}})
+      staged = machine.succeed(f"{api}/backups/restore/prepare -d '{prepare}' | jq --raw-output .id").strip()
+      confirm = json.dumps({"id": staged, "confirm": "RESTORE"})
+      pid = service("MainPID")
+      machine.succeed(f"{api}/backups/restore -d '{confirm}' | jq --exit-status '.status == \"restarting\"'")
+      machine.wait_until_succeeds(f"{api}/auth/login -d '{owner}'")
+      machine.succeed(f"{api}/backups/restore | jq --exit-status .last.ok")
+      assert service("MainPID") == pid, "the server did not re-execute in place"
+      assert service("NRestarts") == "0", "systemd restarted the server"
+
+    with subtest("admin commands run against the service's data and base URL"):
+      link = machine.succeed("opentodo-manage reset-owner-password")
+      assert f"{url}/" in link, link
+  '';
+}
