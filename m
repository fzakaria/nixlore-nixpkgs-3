From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] datalad: init module
Date: Tue, 29 Dec 2026 19:50:34 +0000
Message-ID: <609080.patch.b3da8ebf8c97@nixpkgs.nixlore.dev>
In-Reply-To: <609080@nixpkgs.nixlore.dev>
References: <609080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609080/commits/b3da8ebf8c9713dc231638d0e318746f54da5848
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables both bash and zsh integration by default.
---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/datalad.nix | 45 ++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/programs/datalad.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..c08c20fcd357 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -204,6 +204,7 @@
   ./programs/corefreq.nix
   ./programs/cpu-energy-meter.nix
   ./programs/criu.nix
+  ./programs/datalad.nix
   ./programs/dconf.nix
   ./programs/devenv.nix
   ./programs/digitalbitbox/default.nix
diff --git a/nixos/modules/programs/datalad.nix b/nixos/modules/programs/datalad.nix
new file mode 100644
index 000000000000..7df7bbd6b345
--- /dev/null
+++ b/nixos/modules/programs/datalad.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib.options) mkEnableOption mkPackageOption;
+  inherit (lib.modules) mkIf mkAfter;
+  inherit (lib.meta) getExe';
+
+  cfg = config.programs.datalad;
+in
+{
+  options.programs.datalad = {
+    enable = mkEnableOption "datalad, a data management and distribution platform";
+    package = mkPackageOption pkgs "datalad" { };
+
+    enableBashIntegration = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to enable Bash integration.";
+    };
+    enableZshIntegration = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to enable Zsh integration.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    programs = {
+      bash.interactiveShellInit = mkIf cfg.enableBashIntegration (mkAfter ''
+        source <(${getExe' cfg.package "datalad"} shell-completion)
+      '');
+      zsh.interactiveShellInit = mkIf cfg.enableZshIntegration (mkAfter ''
+        source <(${getExe' cfg.package "datalad"} shell-completion)
+      '');
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ sarahec ];
+}
