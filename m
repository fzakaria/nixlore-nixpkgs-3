From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tangled-bobbin: init module
Date: Mon, 21 Dec 2026 22:08:47 +0000
Message-ID: <605737.patch.1734d0c9d834@nixpkgs.nixlore.dev>
In-Reply-To: <605737@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737/commits/1734d0c9d8349d3ab22e4e8491918890b9b6d025
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/misc/tangled-bobbin.nix  | 172 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tangled-bobbin.nix                |  23 +++
 pkgs/by-name/ta/tangled-bobbin/package.nix    |   3 +
 6 files changed, 202 insertions(+)
 create mode 100644 nixos/modules/services/misc/tangled-bobbin.nix
 create mode 100644 nixos/tests/tangled-bobbin.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9cffc85f3081..15d483d83261 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [Tangled knot](https://tangled.org/tangled.org/core), the git server for Tangled, the code hosting platform based on AT Protocol. Available as [services.tangled-knot](#opt-services.tangled-knot.enable). New private repositories are indexed through Tangled's mirror by default; set [services.tangled-knot.settings.sync.indexers](#opt-services.tangled-knot.settings) to `[ ]` to opt out.
 
+- [Tangled bobbin](https://tangled.org/tangled.org/core), the network index for Tangled, the code hosting platform based on AT Protocol. Available as [services.tangled-bobbin](#opt-services.tangled-bobbin.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index faa29733db89..0f5c8cfc290a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1045,6 +1045,7 @@
   ./services/misc/sysprof.nix
   ./services/misc/tabby.nix
   ./services/misc/tandoor-recipes.nix
+  ./services/misc/tangled-bobbin.nix
   ./services/misc/tangled-knot.nix
   ./services/misc/taskchampion-sync-server.nix
   ./services/misc/taskserver
diff --git a/nixos/modules/services/misc/tangled-bobbin.nix b/nixos/modules/services/misc/tangled-bobbin.nix
new file mode 100644
index 000000000000..d16033f224f7
--- /dev/null
+++ b/nixos/modules/services/misc/tangled-bobbin.nix
@@ -0,0 +1,172 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.tangled-bobbin;
+
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  settingsFormat = pkgs.formats.toml { };
+
+  rendered = settingsFormat.generate "bobbin.toml" (
+    lib.filterAttrs (_: value: value != { }) (
+      lib.filterAttrsRecursive (_: value: value != null) cfg.settings
+    )
+  );
+
+  configFile =
+    if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
+      pkgs.runCommand "bobbin-config.toml" { nativeBuildInputs = [ cfg.package ]; } ''
+        bobbin --config ${rendered} validate
+        ln -s ${rendered} $out
+      ''
+    else
+      rendered;
+in
+{
+  options.services.tangled-bobbin = {
+    enable = mkEnableOption "bobbin, the Tangled network index";
+
+    package = mkPackageOption pkgs "tangled-bobbin" { };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/bobbin.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+        Every `BOBBIN_*` variable it sets overrides the matching key in
+        {option}`services.tangled-bobbin.settings`, so use it for secrets.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          server = {
+            binds = mkOption {
+              type = types.listOf types.str;
+              default = [
+                "127.0.0.1:8090"
+                "[::1]:8090"
+              ];
+              description = "Addresses the XRPC server listens on.";
+            };
+
+            trusted_proxies = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [ "127.0.0.1" ];
+              description = ''
+                IP addresses or CIDR blocks of reverse proxies in front of bobbin,
+                whose `x-forwarded-for` header bobbin trusts.
+                Leave empty when bobbin takes connections directly.
+              '';
+            };
+
+            cors_origins = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [ "https://tangled.example.com" ];
+              description = "Browser origins allowed to call XRPC, or `*` for every origin.";
+            };
+          };
+
+          service_auth.did = mkOption {
+            type = types.str;
+            example = "did:web:index.example.com";
+            description = "The index's own DID.";
+          };
+
+          hydrant.url = mkOption {
+            type = types.str;
+            example = "wss://hydrant.example.com";
+            description = "Base URL of the hydrant instance bobbin rebuilds its index from on every start.";
+          };
+
+          slingshot.url = mkOption {
+            type = types.str;
+            example = "https://hydrant.example.com";
+            description = "Slingshot used to fetch records and resolve identities.";
+          };
+
+          mirror.url = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "https://mirror.example.com";
+            description = "Knotmirror serving repository contents. Without it, repository pages have no code.";
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for bobbin. Keys beyond the ones declared here are passed through unchanged,
+        and `bobbin validate` checks the result at build time.
+        Run `bobbin config-template` for the full list of keys.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.tangled-bobbin = {
+      description = "Tangled network index";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        DynamicUser = true;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = "${lib.getExe cfg.package} --config ${configFile}";
+        Restart = "on-failure";
+        RestartSec = 5;
+        LimitNOFILE = 65536;
+        CapabilityBoundingSet = [ "" ];
+        NoNewPrivileges = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ esteve ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8772eac92e39..8fecf07b176f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1907,6 +1907,7 @@ in
   tandoor-recipes-media = runTest ./tandoor-recipes-media.nix;
   tandoor-recipes-script-name = runTest ./tandoor-recipes-script-name.nix;
   tang = runTest ./tang.nix;
+  tangled-bobbin = runTest ./tangled-bobbin.nix;
   tangled-knot = runTest ./tangled-knot.nix;
   taskchampion-sync-server = runTest ./taskchampion-sync-server.nix;
   taskserver = runTest ./taskserver.nix;
diff --git a/nixos/tests/tangled-bobbin.nix b/nixos/tests/tangled-bobbin.nix
new file mode 100644
index 000000000000..7370052aaf43
--- /dev/null
+++ b/nixos/tests/tangled-bobbin.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "tangled-bobbin";
+  meta.maintainers = with lib.maintainers; [ esteve ];
+
+  nodes.machine = {
+    services.tangled-bobbin = {
+      enable = true;
+      settings = {
+        service_auth.did = "did:web:index.example.com";
+        # Neither is reachable in the VM, bobbin has to start regardless
+        hydrant.url = "ws://127.0.0.1:13010";
+        slingshot.url = "http://127.0.0.1:13011";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("tangled-bobbin.service")
+    machine.wait_for_open_port(8090)
+    machine.succeed("curl --fail http://127.0.0.1:8090/.well-known/did.json | grep did:web:index.example.com")
+  '';
+}
diff --git a/pkgs/by-name/ta/tangled-bobbin/package.nix b/pkgs/by-name/ta/tangled-bobbin/package.nix
index a42587523130..f73cda4b9024 100644
--- a/pkgs/by-name/ta/tangled-bobbin/package.nix
+++ b/pkgs/by-name/ta/tangled-bobbin/package.nix
@@ -10,6 +10,7 @@
   cacert,
   gitMinimal,
   writableTmpDirAsHomeHook,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -47,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests start servers on localhost
   __darwinAllowLocalNetworking = true;
 
+  passthru.tests.nixos = nixosTests.tangled-bobbin;
+
   meta = {
     description = "Index of the Tangled network, serving the Tangled API";
     homepage = "https://tangled.org/tangled.org/core";
