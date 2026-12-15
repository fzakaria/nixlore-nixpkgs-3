From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] programs.opencode: init
Date: Tue, 15 Dec 2026 20:18:17 +0000
Message-ID: <602935.patch.dc49db0e6a41@nixpkgs.nixlore.dev>
In-Reply-To: <602935@nixpkgs.nixlore.dev>
References: <602935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602935/commits/dc49db0e6a417b959d44141092002ee29db7945d
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215201817.Am-K5FAeekQbBGsdUF9g3w6RIKapVzS9Uj_CGlf3QUQ@z>

---
 .../manual/release-notes/rl-2705.section.md   |  4 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/opencode.nix           | 46 +++++++++++++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 nixos/modules/programs/opencode.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ef7f58096dcb..e4ca2b23e37c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,8 +24,12 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
+- [opencode](https://github.com/anomalyco/opencode) The open source coding agent.
+
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad63f112bda1..8bd8ee5f886b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -307,6 +307,7 @@
   ./programs/obs-studio.nix
   ./programs/oddjobd.nix
   ./programs/onlyoffice.nix
+  ./programs/opencode.nix
   ./programs/opengamepadui.nix
   ./programs/openlogi.nix
   ./programs/openvpn3.nix
diff --git a/nixos/modules/programs/opencode.nix b/nixos/modules/programs/opencode.nix
new file mode 100644
index 000000000000..376385a7a30c
--- /dev/null
+++ b/nixos/modules/programs/opencode.nix
@@ -0,0 +1,46 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.opencode;
+  settingsFormat = pkgs.formats.json { };
+in
+{
+  options.programs.opencode = {
+    enable = lib.mkEnableOption "OpenCode, an open source AI coding agent";
+
+    package = lib.mkPackageOption pkgs "opencode" { };
+
+    settings = lib.mkOption {
+      inherit (settingsFormat) type;
+      default = { };
+      description = ''
+        Global OpenCode configuration written to {file}`/etc/opencode/opencode.json`.
+
+        See <https://opencode.ai/docs/config/> for available options.
+      '';
+      example = lib.literalExpression ''
+        {
+          model = "anthropic/claude-sonnet-4-5";
+          update = "notify";
+          compaction = {
+            auto = true;
+          };
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."opencode/opencode.json" = lib.mkIf (cfg.settings != { }) {
+      source = settingsFormat.generate "opencode.json" cfg.settings;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ guelakais ];
+}
