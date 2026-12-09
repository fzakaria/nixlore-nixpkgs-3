From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/wezterm: init
Date: Wed, 09 Dec 2026 10:45:48 +0000
Message-ID: <599780.patch.3524d93e5840@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780/commits/3524d93e5840b0cdcc20dfc3dbdf87961f1fe9a8
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/wezterm.nix | 39 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 nixos/modules/programs/wezterm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 34952319ab8b..4a2fc866086f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -391,6 +391,7 @@
   ./programs/wayland/wayfire.nix
   ./programs/wayland/wayvnc.nix
   ./programs/weylus.nix
+  ./programs/wezterm.nix
   ./programs/whois.nix
   ./programs/winbox.nix
   ./programs/wireshark.nix
diff --git a/nixos/modules/programs/wezterm.nix b/nixos/modules/programs/wezterm.nix
new file mode 100644
index 000000000000..53c90f1001f0
--- /dev/null
+++ b/nixos/modules/programs/wezterm.nix
@@ -0,0 +1,39 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.wezterm;
+  weztermLib = import ../../../pkgs/by-name/we/wezterm/lib.nix { inherit lib; };
+in
+{
+  options.programs.wezterm = lib.mkOption {
+    default = { };
+    description = "wezterm, a GPU-accelerated cross-platform terminal emulator";
+    type = weztermLib.weztermOptions;
+  };
+
+  config = lib.mkMerge [
+    {
+      programs.wezterm.package = lib.mkDefault pkgs.wezterm;
+    }
+    (lib.mkIf cfg.enable {
+      environment.systemPackages = [ cfg.package ];
+
+      environment.etc."xdg/wezterm/wezterm.lua".text = weztermLib.mkWeztermConfig {
+        settings = weztermLib.mkSettings cfg;
+        fullScreen = cfg.fullScreen;
+        extraConfig = cfg.extraConfig;
+      };
+
+      system.services.wezterm-mux-server = lib.mkIf cfg.enableMuxServer {
+        imports = [ pkgs.wezterm.services.default ];
+        wezterm.package = cfg.package;
+      };
+    })
+  ];
+
+  meta.maintainers = [ lib.maintainers.guelakais ];
+}
