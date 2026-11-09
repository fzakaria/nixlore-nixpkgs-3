From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bifroest: init
Date: Mon, 09 Nov 2026 16:52:03 +0000
Message-ID: <585575.patch.d2c32e1e1b2f@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/d2c32e1e1b2f3b61609d5b97e7976ea483280a71
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/bifroest.nix  | 76 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 nixos/modules/services/networking/bifroest.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 8e67b5223ecc..2f885a8b97a5 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Bifröst](https://bifroest.engity.org/), highly customizable SSH server with several ways to authorize a user and where and how to execute its session. Available as [services.bifroest](#opt-services.bifroest.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 870ff65f9860..f07256791c48 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1208,6 +1208,7 @@
   ./services/networking/babeld.nix
   ./services/networking/bee.nix
   ./services/networking/biboumi.nix
+  ./services/networking/bifroest.nix
   ./services/networking/bind.nix
   ./services/networking/bird-lg.nix
   ./services/networking/bird.nix
diff --git a/nixos/modules/services/networking/bifroest.nix b/nixos/modules/services/networking/bifroest.nix
new file mode 100644
index 000000000000..98d53f58a485
--- /dev/null
+++ b/nixos/modules/services/networking/bifroest.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    singleton
+    ;
+
+  inherit (lib.types) attrsOf str;
+
+  cfg = config.services.bifroest;
+  yaml = pkgs.formats.yaml { };
+in
+{
+  options.services.bifroest = {
+    enable = mkEnableOption "Engity's Bifröst, a feature-rich SSH server";
+    pakckage = mkPackageOption pkgs "bifroest" { };
+    settings = mkOption {
+      inherit (yaml) type;
+      description = "Structured settings for Bifröst. Please see the [configuration reference](https://bifroest.engity.org/reference/configuration/) upstream.";
+      default = { };
+    };
+    tests = mkOption {
+      type = attrsOf str;
+      description = "Lua tests for Bifröst to be checked before the system is activated. Please see the [testing guide](https://bifroest.engity.org/guides/testing/) upstream.";
+      default = { };
+    };
+  };
+  config =
+    let
+      bifroest = getExe cfg.package;
+      configFile = yaml.generate "bifroest.yaml" cfg.settings;
+      testDir = pkgs.symlinkJoin {
+        name = "bifroest-tests-directory";
+        paths = mapAttrsToList (name: code: pkgs.writeText "bifroest-test-${name}" code) cfg.tests;
+      };
+    in
+    mkIf cfg.enable {
+      assertions = singleton {
+        assertion = cfg.settings != { };
+        message = "The Bifröst server has not been configured. Use 'services.bifroest.settings' to define a configuration for the server to use.";
+      };
+
+      system.checks = lib.mkIf (cfg.tests != { }) [
+        (pkgs.runCommand "bifroest-tests-runner" { } ''
+          "${bifroest} test --configuration=${configFile} ${testDir}"
+        '')
+      ];
+
+      security.pam.services.bifroest = { };
+
+      systemd.services.bifroest = {
+        wants = [ "network.target" ];
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        unitConfig = {
+          Description = "Bifröst Server";
+          Documentation = "https://bifroest.engity.org";
+        };
+        serviceConfig = {
+          ExecStart = "${bifroest} run --configuration=${configFile}";
+          Restart = "always";
+          Type = "simple";
+        };
+      };
+    };
+}
