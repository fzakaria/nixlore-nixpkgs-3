From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/doubletake: add module
Date: Sat, 02 Jan 2027 12:25:28 +0000
Message-ID: <610529.patch.214706d73ecd@nixpkgs.nixlore.dev>
In-Reply-To: <610529@nixpkgs.nixlore.dev>
References: <610529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610529/commits/214706d73ecd8d5b96871f73d438d93ae9c6e00f
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/programs/doubletake.nix | 43 +++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/programs/doubletake.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cec0b41d2ca9..63083c742b81 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -208,6 +208,7 @@
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
+  ./programs/doubletake.nix
   ./programs/droidcam.nix
   ./programs/dublin-traceroute.nix
   ./programs/dux-calendar.nix
diff --git a/nixos/modules/programs/doubletake.nix b/nixos/modules/programs/doubletake.nix
new file mode 100644
index 000000000000..1d5047a22c35
--- /dev/null
+++ b/nixos/modules/programs/doubletake.nix
@@ -0,0 +1,43 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.doubletake;
+in
+{
+  options.programs.doubletake = {
+    enable = lib.mkEnableOption "doubletake, an AirPlay sender for Linux";
+
+    package = lib.mkPackageOption pkgs "doubletake" { };
+
+    systemd = {
+      enable = lib.mkEnableOption "systemd user service for doubletake" // {
+        default = true;
+      };
+
+      target = lib.mkOption {
+        type = lib.types.str;
+        default = "default.target";
+        description = ''
+          The systemd target that will automatically start the doubletake service.
+
+          By default, doubletake starts with the user session (`default.target`).
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
+
+    systemd.user.services.doubletake.wantedBy = lib.mkIf cfg.systemd.enable [ cfg.systemd.target ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ MuntasirSZN ];
+}
