From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dux-edit: add module
Date: Sat, 19 Dec 2026 09:40:16 +0000
Message-ID: <604582.patch.be53576a868d@nixpkgs.nixlore.dev>
In-Reply-To: <604582@nixpkgs.nixlore.dev>
References: <604582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604582/commits/be53576a868d65dd6fc168a5a5111f1c0e79d25f
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/programs/dux-edit.nix | 33 +++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)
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
index 000000000000..b680d84178d2
--- /dev/null
+++ b/nixos/modules/programs/dux-edit.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.dux-edit;
+in
+{
+  options.programs.dux-edit = {
+    enable = lib.mkEnableOption ''
+      Dux Edit, a text and document editor for Wayland.
+
+      By default, the module enables Polkit and the setuid `pkexec` wrapper
+      to open and save files as an administrator.
+      Set {option}`security.polkit.enablePkexecWrapper` to `false` to disable the wrapper'';
+
+    package = lib.mkPackageOption pkgs "dux-edit" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    security.polkit = {
+      enable = lib.mkDefault true;
+      enablePkexecWrapper = lib.mkDefault true;
+    };
+  };
+
+  meta.teams = [ lib.teams.duxlabs ];
+}
