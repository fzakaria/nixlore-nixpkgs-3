From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/dux-edit: add module
Date: Sat, 19 Dec 2026 09:40:16 +0000
Message-ID: <604582.patch.393e77044871@nixpkgs.nixlore.dev>
In-Reply-To: <604582@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582/commits/393e77044871339fd87e1f9b59eb99d301515eaa
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3)
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/dux-edit.nix | 76 +++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 nixos/modules/programs/dux-edit.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..0a21a28595ee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -213,6 +213,7 @@
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/dux-calendar.nix
+  ./programs/dux-edit.nix
   ./programs/dux-files.nix
   ./programs/dux-search.nix
   ./programs/ente-auth.nix
diff --git a/nixos/modules/programs/dux-edit.nix b/nixos/modules/programs/dux-edit.nix
new file mode 100644
index 000000000000..ca883040e8fa
--- /dev/null
+++ b/nixos/modules/programs/dux-edit.nix
@@ -0,0 +1,76 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dux-edit;
+  plugins = lib.filterAttrs (_: plugin: plugin.enable) cfg.plugins;
+in
+{
+  options.programs.dux-edit = {
+    enable = lib.mkEnableOption "Dux Edit, a text and document editor for Wayland";
+
+    package = lib.mkPackageOption pkgs "dux-edit" { };
+
+    plugins = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options = {
+            enable = lib.mkOption {
+              type = lib.types.bool;
+              default = true;
+              description = "Whether to install this plugin system-wide.";
+            };
+
+            src = lib.mkOption {
+              type = lib.types.path;
+              description = "Package or directory containing the plugin's `plugin.json` manifest and QML files.";
+            };
+          };
+        }
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          DuxForge.src = pkgs.fetchFromGitHub {
+            owner = "duxlabs-dev";
+            repo = "dux-plugins";
+            rev = "8721d2b15303006a670d24ea4f92d50bf601260c";
+            hash = "sha256-Dt9dlYWm8hUNk3sjxQwHkD8UAAuJ5HXRviXrUtyhgW4=";
+          } + "/DuxForge";
+        }
+      '';
+      description = ''
+        Dux Edit plugins to install for all users.
+        Use a single directory name for each plugin under `/etc/xdg/dux/edit/plugins`.
+        Only install plugins from trusted sources. Plugins can run commands as the user.
+        Users activate plugins in Dux Edit's Plugins settings.
+        A user-installed plugin takes precedence over a system plugin with the same ID.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = lib.mapAttrsToList (name: _: {
+      assertion =
+        !builtins.elem name [
+          ""
+          "."
+          ".."
+        ]
+        && !lib.hasInfix "/" name;
+      message = "programs.dux-edit.plugins: ${builtins.toJSON name} must be a single directory name.";
+    }) plugins;
+
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = lib.mapAttrs' (
+      name: plugin: lib.nameValuePair "xdg/dux/edit/plugins/${name}" { source = plugin.src; }
+    ) plugins;
+  };
+
+  meta.teams = [ lib.teams.duxlabs ];
+}
