From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/trek: init module
Date: Wed, 16 Dec 2026 09:46:30 +0000
Message-ID: <603125.patch.47083e428f94@nixpkgs.nixlore.dev>
In-Reply-To: <603125@nixpkgs.nixlore.dev>
References: <603125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603125/commits/47083e428f9411b57a7d24bf659f7389df9ea9c1
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/trek.nix      | 170 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/trek.nix                          |  16 ++
 pkgs/by-name/tr/trek/package.nix              |  14 +-
 6 files changed, 199 insertions(+), 5 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/trek.nix
 create mode 100644 nixos/tests/trek.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..6e0cafc5651d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [TREK](https://liketrek.com), a self-hosted collaborative travel and trip planner. Available as [services.trek](#opt-services.trek.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..85a9a1ee074a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1901,6 +1901,7 @@
   ./services/web-apps/szurubooru.nix
   ./services/web-apps/tabbyapi.nix
   ./services/web-apps/tranquil-pds.nix
+  ./services/web-apps/trek.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/tuliprox.nix
diff --git a/nixos/modules/services/web-apps/trek.nix b/nixos/modules/services/web-apps/trek.nix
new file mode 100644
index 000000000000..80c22c5fcbe1
--- /dev/null
+++ b/nixos/modules/services/web-apps/trek.nix
@@ -0,0 +1,170 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.trek;
+
+  appDir = "/var/lib/trek/app";
+in
+{
+  options.services.trek = {
+    enable = lib.mkEnableOption "TREK, a self-hosted collaborative travel planner";
+
+    package = lib.mkPackageOption pkgs "trek" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the port TREK listens on in the firewall.";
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
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 3000;
+            description = "Port on which the web interface and API are served.";
+          };
+
+          HOST = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+            description = "Address TREK binds to.";
+          };
+
+          NODE_ENV = lib.mkOption {
+            type = lib.types.str;
+            default = "production";
+            description = ''
+              Runtime environment.
+              TREK only serves its web interface when this is `production`.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = {
+        APP_URL = "https://trek.example.com";
+        TRUST_PROXY = 1;
+        FORCE_HTTPS = true;
+        DEFAULT_LANGUAGE = "en";
+      };
+      description = ''
+        Environment variables for TREK, see the
+        [upstream reference](https://github.com/liketrek/TREK/wiki/Environment-Variables).
+        Booleans are converted to `"true"` or `"false"`, and `null` values are dropped.
+
+        Do not put secrets here, as they would end up in the world-readable Nix store.
+        Use {option}`services.trek.environmentFile` instead.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.coercedTo lib.types.path lib.singleton (lib.types.listOf lib.types.path)
+      );
+      default = null;
+      example = "/run/secrets/trek.env";
+      description = ''
+        Environment files, in the format of {manpage}`systemd.exec(5)`, for variables that must not end up in the Nix store.
+        This is where values such as `ENCRYPTION_KEY`, `SMTP_PASS` and `OIDC_CLIENT_SECRET` belong.
+      '';
+    };
+
+    kitinerary = lib.mkPackageOption pkgs [ "kdePackages" "kitinerary" ] {
+      nullable = true;
+      extraDescription = "It provides the extractor that imports booking confirmations as reservations. If set to `null`, the booking imports feature is disabled.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.trek = {
+      description = "TREK travel planner";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment =
+        lib.mapAttrs (_: v: if lib.isBool v then lib.boolToString v else toString v) (
+          lib.filterAttrs (_: v: v != null) cfg.settings
+        )
+        // lib.optionalAttrs (cfg.kitinerary != null) {
+          KITINERARY_EXTRACTOR_PATH = "${cfg.kitinerary}/libexec/kf6/kitinerary-extractor";
+        };
+
+      serviceConfig = {
+        Type = "simple";
+        DynamicUser = true;
+
+        StateDirectory = [
+          "trek"
+          "trek/app"
+          "trek/data"
+          "trek/uploads"
+        ];
+        StateDirectoryMode = "0700";
+
+        BindReadOnlyPaths = [ "${cfg.package}/share/trek:${appDir}" ];
+
+        WorkingDirectory = "${appDir}/server";
+        ExecStart = lib.getExe cfg.package;
+
+        EnvironmentFile = cfg.environmentFile;
+
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # V8 JITs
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
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.PORT;
+  };
+
+  meta.maintainers = with lib.maintainers; [ charludo ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e4a285debfab..b53dabf7dab7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1945,6 +1945,7 @@ in
   tranquil-pds = runTest ./tranquil-pds.nix;
   transfer-sh = runTest ./transfer-sh.nix;
   transmission_4 = runTest ./transmission.nix;
+  trek = runTest ./trek.nix;
   trezord = runTest ./trezord.nix;
   trickster = runTest ./trickster.nix;
   trilium-server = runTestOn [ "x86_64-linux" ] ./trilium-server.nix;
diff --git a/nixos/tests/trek.nix b/nixos/tests/trek.nix
new file mode 100644
index 000000000000..2388eb6d006f
--- /dev/null
+++ b/nixos/tests/trek.nix
@@ -0,0 +1,16 @@
+{ lib, ... }:
+{
+  name = "trek";
+  meta.maintainers = with lib.maintainers; [ charludo ];
+
+  nodes.machine = {
+    services.trek.enable = true;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("trek.service")
+    machine.wait_for_open_port(3000)
+    machine.succeed("curl --fail http://localhost:3000/api/health")
+    machine.succeed("curl --fail http://localhost:3000/ | grep -i '<title>'")
+  '';
+}
diff --git a/pkgs/by-name/tr/trek/package.nix b/pkgs/by-name/tr/trek/package.nix
index beec0ae12e37..1e4471bdab63 100644
--- a/pkgs/by-name/tr/trek/package.nix
+++ b/pkgs/by-name/tr/trek/package.nix
@@ -8,6 +8,7 @@
   python3,
   makeWrapper,
   nix-update-script,
+  nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -99,11 +100,14 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^v([0-9.]+)$"
-    ];
+  passthru = {
+    tests = { inherit (nixosTests) trek; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v([0-9.]+)$"
+      ];
+    };
   };
 
   meta = {
