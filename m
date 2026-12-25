From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/any2nix-api: init
Date: Fri, 25 Dec 2026 20:02:31 +0000
Message-ID: <607358.patch.049b09886b79@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/049b09886b79079daeb7fb3eb32fb0a411f0bb5b
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/any2nix-api.nix   | 79 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/any2nix-api.nix                   | 31 ++++++++
 pkgs/by-name/an/any2nix-api/package.nix       | 10 ++-
 6 files changed, 122 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/misc/any2nix-api.nix
 create mode 100644 nixos/tests/any2nix-api.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..8f8965f9788a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
+- [any2nix-api](https://tangled.org/gs-101.dev/any2nix), a JSON-based API server for translating serialization formats to Nix, is available as [services.any2nix-api](#opt-services.any2nix-api.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54b7958a3f45..b99bfae35d39 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -879,6 +879,7 @@
   ./services/misc/ananicy.nix
   ./services/misc/angrr.nix
   ./services/misc/anki-sync-server.nix
+  ./services/misc/any2nix-api.nix
   ./services/misc/apache-kafka.nix
   ./services/misc/atuin.nix
   ./services/misc/aurral.nix
diff --git a/nixos/modules/services/misc/any2nix-api.nix b/nixos/modules/services/misc/any2nix-api.nix
new file mode 100644
index 000000000000..36db28b9d00f
--- /dev/null
+++ b/nixos/modules/services/misc/any2nix-api.nix
@@ -0,0 +1,79 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.any2nix-api;
+in
+{
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+  options.services.any2nix-api = {
+    enable = lib.mkEnableOption "any2nix-api, an API server for translating serialization formats to Nix";
+    package = lib.mkPackageOption pkgs "any2nix-api" { };
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The IP address on which any2nix-api listens.
+      '';
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      example = 8080;
+      description = ''
+        The port on which any2nix-api listens.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/any2nix-api.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)` to be passed to the service.
+      '';
+    };
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      example = {
+        RUST_LOG = "debug";
+      };
+      description = ''
+        Extra environment variables to pass to the any2nix-api service.
+      '';
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for any2nix-api.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.any2nix-api = {
+      description = "any2nix-api service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        ANY2NIX_API_HOST = cfg.address;
+        ANY2NIX_API_PORT = toString cfg.port;
+      }
+      // cfg.extraEnvironment;
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = "5s";
+        DynamicUser = true;
+      };
+    };
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f344c606043a..7d32310b421f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -289,6 +289,7 @@ in
   anki-sync-server = runTest ./anki-sync-server.nix;
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
+  any2nix-api = runTest ./any2nix-api.nix;
   apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
   apparmor = runTest ./apparmor;
diff --git a/nixos/tests/any2nix-api.nix b/nixos/tests/any2nix-api.nix
new file mode 100644
index 000000000000..f8122a0d41e1
--- /dev/null
+++ b/nixos/tests/any2nix-api.nix
@@ -0,0 +1,31 @@
+{ lib, ... }:
+let
+  port = 3000;
+in
+{
+  name = "any2nix-api";
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+  nodes.machine =
+    { ... }:
+    {
+      services.any2nix-api = {
+        enable = true;
+        address = "127.0.0.1";
+        inherit port;
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("any2nix-api.service")
+    machine.wait_for_open_port(${toString port})
+
+    # Test root endpoint.
+    response = machine.succeed("curl -fsS http://127.0.0.1:${toString port}/")
+    assert "any2nix-api" in response
+
+    # Test conversion endpoint.
+    conversion = machine.succeed(
+        'curl -fsS -X POST -H "Content-Type: application/json" -d \'{"input": "[package]\\nname = \\"any2nix\\""}\' http://127.0.0.1:${toString port}/v1/toml'
+    )
+    assert "any2nix" in conversion
+  '';
+}
diff --git a/pkgs/by-name/an/any2nix-api/package.nix b/pkgs/by-name/an/any2nix-api/package.nix
index cf58fa33756f..c52de6b26c71 100644
--- a/pkgs/by-name/an/any2nix-api/package.nix
+++ b/pkgs/by-name/an/any2nix-api/package.nix
@@ -2,6 +2,7 @@
   fetchFromTangled,
   lib,
   nix-update-script,
+  nixosTests,
   rustPlatform,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,8 +16,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   cargoHash = "sha256-k+7FXcyn5hdW3da9xFMePaZZ90ET3zrq0HtSHgGdS0I=";
   buildAndTestSubdir = "any2nix-api";
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=${finalAttrs.pname}-v(.*)" ];
+  passthru = {
+    tests = {
+      inherit (nixosTests) any2nix-api;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=${finalAttrs.pname}-v(.*)" ];
+    };
   };
   meta = {
     description = "JSON-based API for translating from different formats to Nix";
