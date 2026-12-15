From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs.opencode: init
Date: Tue, 15 Dec 2026 20:18:17 +0000
Message-ID: <602935.patch.6569fd8e80fb@nixpkgs.nixlore.dev>
In-Reply-To: <602935@nixpkgs.nixlore.dev>
References: <602935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602935/commits/6569fd8e80fbed75d9f8422cf228e8c55a6b570f
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/opencode.nix | 46 +++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/opencode.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 149e80a60f7a..eca75dac2649 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -308,6 +308,7 @@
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
