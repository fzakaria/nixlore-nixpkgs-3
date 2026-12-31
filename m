From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nightscout: init
Date: Thu, 31 Dec 2026 09:58:17 +0000
Message-ID: <609765.patch.922df2717063@nixpkgs.nixlore.dev>
In-Reply-To: <609765@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765/commits/922df2717063fa033ccf4f1e64f8274722e7e938
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231095817.bb78ynuM8ArpKIthWahxWzwYdBfnYA15lZfX86IxRFo@z>

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/nightscout.nix  | 136 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nightscout.nix                    |  29 ++++
 pkgs/by-name/ni/nightscout/package.nix        |   2 +
 5 files changed, 169 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/nightscout.nix
 create mode 100644 nixos/tests/nightscout.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c36cb3d74a38..6af9ace3617c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1841,6 +1841,7 @@
   ./services/web-apps/nextjs-ollama-llm-ui.nix
   ./services/web-apps/nexus.nix
   ./services/web-apps/nifi.nix
+  ./services/web-apps/nightscout.nix
   ./services/web-apps/nipap.nix
   ./services/web-apps/node-red.nix
   ./services/web-apps/nogon.nix
diff --git a/nixos/modules/services/web-apps/nightscout.nix b/nixos/modules/services/web-apps/nightscout.nix
new file mode 100644
index 000000000000..83c1d399d5d1
--- /dev/null
+++ b/nixos/modules/services/web-apps/nightscout.nix
@@ -0,0 +1,136 @@
+{
+  config,
+  options,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.nightscout;
+  opt = options.services.nightscout;
+in
+{
+  options.services.nightscout = {
+    enable = lib.mkEnableOption "Nightscout (cgm-remote-monitor)";
+
+    package = lib.mkPackageOption pkgs "nightscout" { };
+
+    host = lib.mkOption {
+      type = lib.types.nonEmptyStr;
+      default = "127.0.0.1";
+      description = "Address on which Nightscout listens.";
+      example = "0.0.0.0";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 1337;
+      description = "Port on which Nightscout listens.";
+      example = 1338;
+    };
+
+    openFirewall = lib.mkEnableOption "opening ports in the firewall for Nightscout";
+
+    enableLocalDB = lib.mkEnableOption "automatic setup of a local MongoDB database for Nightscout";
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to an environment file containing sensitive configuration such as `API_SECRET` and `MONGODB_URI`.
+
+        Values in this file override those specified in {option}`${opt.environment}`.
+      '';
+      example = "/run/secrets/nightscout.env";
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Environment variables used to configure Nightscout.
+        See the [upstream documentation](https://github.com/nightscout/cgm-remote-monitor#environment) for available options.
+
+        If `JWT_SECRET_FILE` is unset, a persistent JWT signing key is generated in the service's state directory on first startup.
+
+        Values are stored in the world-readable Nix store. Use {option}`${opt.environmentFile}` for sensitive values.
+      '';
+      example = lib.literalExpression ''
+        {
+          INSECURE_USE_HTTP = "true";
+          AUTH_DEFAULT_ROLES = "denied";
+          ENABLE = "careportal basal dbsize rawbg iob maker cob bwp cage iage sage boluscalc pushover treatmentnotify loop pump profile food openaps bage alexa override cors";
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.nightscout = {
+      description = "Nightscout (cgm-remote-monitor)";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ] ++ lib.optional cfg.enableLocalDB "mongodb.service";
+      requires = lib.optional cfg.enableLocalDB "mongodb.service";
+
+      environment = {
+        NIGHTSCOUT_HOSTNAME = cfg.host;
+        PORT = toString cfg.port;
+        JWT_SECRET_FILE = "%S/nightscout/jwt-secret";
+        MONGODB_URI = lib.mkIf cfg.enableLocalDB "mongodb://127.0.0.1:27017/nightscout";
+      }
+      // cfg.environment;
+
+      preStart = ''
+        # Generate a secret if not given, save it in the state dir.
+        if [ ! -e "$JWT_SECRET_FILE" ]; then
+          ${lib.getExe pkgs.openssl} rand -hex -out "$JWT_SECRET_FILE" 1024
+        fi
+      '';
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        DynamicUser = true;
+        StateDirectory = "nightscout";
+        StateDirectoryMode = "0700";
+        UMask = "0077";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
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
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = "@system-service";
+      };
+    };
+
+    services.mongodb.enable = lib.mkIf cfg.enableLocalDB true;
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = [ lib.maintainers.bddvlpr ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3604c732256e..25612578f57c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1286,6 +1286,7 @@ in
   nginx = import ./nginx { inherit lib runTest; };
   nifi = runTestOn [ "x86_64-linux" ] ./web-apps/nifi.nix;
   nightjar = runTest ./nightjar.nix;
+  nightscout = runTest ./nightscout.nix;
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
   nitter = runTest ./nitter.nix;
diff --git a/nixos/tests/nightscout.nix b/nixos/tests/nightscout.nix
new file mode 100644
index 000000000000..40c060e6baa6
--- /dev/null
+++ b/nixos/tests/nightscout.nix
@@ -0,0 +1,29 @@
+{ pkgs, ... }: {
+  name = "nightscout";
+  meta.maintainers = with pkgs.lib.maintainers; [ bddvlpr ];
+
+  nodes.server = {
+    services.mongodb.package = pkgs.mongodb-ce;
+    services.nightscout = {
+      enable = true;
+      enableLocalDB = true;
+      port = 1338;
+      environment = {
+        INSECURE_USE_HTTP = "true";
+        API_SECRET = "aaaaaaaaaaaa";
+      };
+    };
+
+    systemd.services.nightscout.after = [ "mongodb.service" ];
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("nightscout.service")
+    machine.wait_for_open_port(1338)
+
+    result = json.loads(server.succeed("curl -fsS http://127.0.0.1:1338/api/v1/status.json"))
+    assert result["status"] == "ok" and result["apiEnabled"]
+  '';
+}
diff --git a/pkgs/by-name/ni/nightscout/package.nix b/pkgs/by-name/ni/nightscout/package.nix
index 00b4a3a9d7af..c9c4a9c42e0f 100644
--- a/pkgs/by-name/ni/nightscout/package.nix
+++ b/pkgs/by-name/ni/nightscout/package.nix
@@ -3,6 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
   nodejs,
+  nixosTests,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "nightscout";
@@ -46,6 +47,7 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     updateScript = ./update.sh;
+    tests = { inherit (nixosTests) nightscout; };
   };
 
   meta = {
