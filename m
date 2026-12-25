From: "Gabriel Santos" <git@gs-101.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/any2nix-website: init
Date: Fri, 25 Dec 2026 20:02:35 +0000
Message-ID: <607358.patch.6fea7fd44648@nixpkgs.nixlore.dev>
In-Reply-To: <607358@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358/commits/6fea7fd44648f98d14f37ec3da51161715dbf241
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/misc/any2nix-website.nix | 88 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/any2nix-website.nix               | 29 ++++++
 pkgs/by-name/an/any2nix-website/package.nix   | 10 ++-
 6 files changed, 129 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/misc/any2nix-website.nix
 create mode 100644 nixos/tests/any2nix-website.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8f8965f9788a..b96783ad82c6 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -20,6 +20,8 @@
 
 - [any2nix-api](https://tangled.org/gs-101.dev/any2nix), a JSON-based API server for translating serialization formats to Nix, is available as [services.any2nix-api](#opt-services.any2nix-api.enable).
 
+- [any2nix-website](https://tangled.org/gs-101.dev/any2nix), a web interface for translating serialization formats to Nix, is available as [services.any2nix-website](#opt-services.any2nix-website.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b99bfae35d39..fe38a6001fea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -880,6 +880,7 @@
   ./services/misc/angrr.nix
   ./services/misc/anki-sync-server.nix
   ./services/misc/any2nix-api.nix
+  ./services/misc/any2nix-website.nix
   ./services/misc/apache-kafka.nix
   ./services/misc/atuin.nix
   ./services/misc/aurral.nix
diff --git a/nixos/modules/services/misc/any2nix-website.nix b/nixos/modules/services/misc/any2nix-website.nix
new file mode 100644
index 000000000000..47d2d08c8fba
--- /dev/null
+++ b/nixos/modules/services/misc/any2nix-website.nix
@@ -0,0 +1,88 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.any2nix-website;
+in
+{
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+  options.services.any2nix-website = {
+    enable = lib.mkEnableOption "any2nix-website, a web interface for translating serialization formats to Nix";
+    package = lib.mkPackageOption pkgs "any2nix-website" {
+      extraDescription = ''
+        To avoid hosting {option}`services.any2nix-api` separately, enable the
+        `api` Cargo feature. For more crate features, check out
+        <https://docs.rs/any2nix-website/latest/any2nix_website/#crate-features>.
+      '';
+      example = ''
+        pkgs.any2nix-website.overrideAttrs (old: {
+          cargoBuildFeatures = (old.cargoBuildFeatures or [ ]) ++ [ "api" ];
+          cargoCheckFeatures = (old.cargoCheckFeatures or [ ]) ++ [ "api" ];
+        })
+      '';
+    };
+    address = lib.mkOption {
+      type = lib.types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = ''
+        The IP address on which any2nix-website listens.
+      '';
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 3000;
+      example = 8080;
+      description = ''
+        The port on which any2nix-website listens.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/any2nix-website.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)` to be passed to the service.
+      '';
+    };
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Extra environment variables to pass to the any2nix-website service.
+      '';
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for any2nix-website.
+      '';
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd.services.any2nix-website = {
+      description = "any2nix-website service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        ANY2NIX_WEBSITE_HOST = cfg.address;
+        ANY2NIX_WEBSITE_PORT = toString cfg.port;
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
index 7d32310b421f..69265e78bea1 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -290,6 +290,7 @@ in
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   any2nix-api = runTest ./any2nix-api.nix;
+  any2nix-website = runTest ./any2nix-website.nix;
   apcupsd = runTest ./apcupsd.nix;
   apfs = runTest ./apfs.nix;
   apparmor = runTest ./apparmor;
diff --git a/nixos/tests/any2nix-website.nix b/nixos/tests/any2nix-website.nix
new file mode 100644
index 000000000000..a125eb96986b
--- /dev/null
+++ b/nixos/tests/any2nix-website.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  port = 3000;
+in
+{
+  name = "any2nix-website";
+  meta.maintainers = with lib.maintainers; [ gs-101 ];
+  nodes.machine =
+    { ... }:
+    {
+      services.any2nix-website = {
+        enable = true;
+        address = "127.0.0.1";
+        inherit port;
+      };
+    };
+  testScript = ''
+    machine.wait_for_unit("any2nix-website.service")
+    machine.wait_for_open_port(${toString port})
+
+    # Test root HTML page
+    response = machine.succeed("curl -fsS http://127.0.0.1:${toString port}/")
+    assert "<title>any2nix</title>" in response
+
+    # Test static assets
+    machine.succeed("curl -fsS http://127.0.0.1:${toString port}/assets/index.css")
+    machine.succeed("curl -fsS http://127.0.0.1:${toString port}/assets/index.js")
+  '';
+}
diff --git a/pkgs/by-name/an/any2nix-website/package.nix b/pkgs/by-name/an/any2nix-website/package.nix
index 57f6b33ef55f..9fd606a447b1 100644
--- a/pkgs/by-name/an/any2nix-website/package.nix
+++ b/pkgs/by-name/an/any2nix-website/package.nix
@@ -3,6 +3,7 @@
   fetchFromTangled,
   lib,
   nix-update-script,
+  nixosTests,
   rustPlatform,
   stdenvNoCC,
   writableTmpDirAsHomeHook,
@@ -54,8 +55,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm -rf node_modules
     cd ..
   '';
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=${pname}-v(.*)" ];
+  passthru = {
+    tests = {
+      inherit (nixosTests) any2nix-website;
+    };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=${pname}-v(.*)" ];
+    };
   };
   meta = {
     description = "Web interface for translating from various formats to Nix";
