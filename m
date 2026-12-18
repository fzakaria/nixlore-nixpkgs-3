From: "Pedro Paes" <plpbs@poli.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/chaptarr: init module
Date: Fri, 18 Dec 2026 20:16:55 +0000
Message-ID: <604381.patch.68948bdbc828@nixpkgs.nixlore.dev>
In-Reply-To: <604381@nixpkgs.nixlore.dev>
References: <604381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604381/commits/68948bdbc82852965eeb1e80dd80ec5bd45fbda6
X-GitHub-Login: iacapuca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/misc/servarr/chaptarr.nix        | 94 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/chaptarr.nix                      | 17 ++++
 5 files changed, 115 insertions(+)
 create mode 100644 nixos/modules/services/misc/servarr/chaptarr.nix
 create mode 100644 nixos/tests/chaptarr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2a3ad5109485..3f56dab11ccb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Chaptarr](https://github.com/Chaptarr/chaptarr), an audiobook and eBook collection manager. Available as [services.chaptarr](#opt-services.chaptarr.enable).
+
 - [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..53a98dc2d232 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1021,6 +1021,7 @@
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
   ./services/misc/seerr.nix
+  ./services/misc/servarr/chaptarr.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
   ./services/misc/servarr/radarr.nix
diff --git a/nixos/modules/services/misc/servarr/chaptarr.nix b/nixos/modules/services/misc/servarr/chaptarr.nix
new file mode 100644
index 000000000000..a807adaa302a
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/chaptarr.nix
@@ -0,0 +1,94 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.chaptarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  options = {
+    services.chaptarr = {
+      enable = lib.mkEnableOption "Chaptarr, an audiobook and eBook collection manager";
+
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "/var/lib/chaptarr/";
+        description = "The directory where Chaptarr stores its data files.";
+      };
+
+      package = lib.mkPackageOption pkgs "chaptarr" { };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for Chaptarr
+        '';
+      };
+
+      settings = servarr.mkServarrSettingsOptions "chaptarr" 8789;
+
+      environmentFiles = servarr.mkServarrEnvironmentFiles "chaptarr";
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "chaptarr";
+        description = ''
+          User account under which Chaptarr runs.
+        '';
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "chaptarr";
+        description = ''
+          Group under which Chaptarr runs.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-chaptarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
+    systemd.services.chaptarr = {
+      description = "Chaptarr";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment =
+        servarr.mkServarrSettingsEnvVars "CHAPTARR" cfg.settings // servarr.commonDotnetEnvVars;
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        EnvironmentFile = cfg.environmentFiles;
+        ExecStart = "${cfg.package}/bin/Chaptarr -nobrowser -data='${cfg.dataDir}'";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "chaptarr") {
+      chaptarr = {
+        description = "Chaptarr service";
+        home = cfg.dataDir;
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "chaptarr") {
+      chaptarr = { };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 945eb45b44ae..b5fca9a2fa1e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -419,6 +419,7 @@ in
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
   changedetection-io = runTest ./changedetection-io.nix;
+  chaptarr = runTest ./chaptarr.nix;
   charliecloud = runTest ./charliecloud.nix;
   chhoto-url = runTest ./chhoto-url.nix;
   chipass = runTest ./chipass.nix;
diff --git a/nixos/tests/chaptarr.nix b/nixos/tests/chaptarr.nix
new file mode 100644
index 000000000000..dbc8af0e2cc1
--- /dev/null
+++ b/nixos/tests/chaptarr.nix
@@ -0,0 +1,17 @@
+{ lib, ... }:
+{
+  name = "chaptarr";
+  meta.maintainers = with lib.maintainers; [ iacapuca ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.chaptarr.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("chaptarr.service")
+    machine.wait_for_open_port(8789)
+    machine.succeed("curl --fail http://localhost:8789/ping")
+  '';
+}
