From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polybar: init
Date: Mon, 02 Mar 2020 11:59:11 +0000
Message-ID: <81510.patch.9adfeedd8528@nixpkgs.nixlore.dev>
In-Reply-To: <81510@nixpkgs.nixlore.dev>
References: <81510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81510/commits/9adfeedd8528ad08e26c5e2295c21b6af93e6af0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/polybar.nix | 40 ++++++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/programs/polybar.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6734929b9d4e..b77c3f760321 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -139,6 +139,7 @@
   ./programs/npm.nix
   ./programs/oblogout.nix
   ./programs/plotinus.nix
+  ./programs/polybar.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
   ./programs/sedutil.nix
diff --git a/nixos/modules/programs/polybar.nix b/nixos/modules/programs/polybar.nix
new file mode 100644
index 000000000000..5a314e2cba36
--- /dev/null
+++ b/nixos/modules/programs/polybar.nix
@@ -0,0 +1,40 @@
+{ config, lib, pkgs, ... }:
+
+{
+  options.programs.polybar = with lib; {
+
+    enable =
+      mkEnableOption "Whether to enable <command>polybar</command> system-wide."
+      // {
+        relatedPackages = [ "polybar" ];
+      };
+
+    package = mkOption {
+      default = pkgs.polybar;
+      defaultText = "pkgs.polybar";
+      description = ''
+        The <command>polybar</command> package to enable.
+        This is where the package can be customized.
+      '';
+      example = literalExample ''
+        pkgs.polybar.override {
+          mpdSupport = true;
+          i3Support = true;
+        }
+      '';
+    };
+
+  };
+
+  config = let cfg = config.programs.polybar;
+  in lib.mkIf cfg.enable {
+
+    fonts.fonts = [ pkgs.siji ];
+    # default polybar font containing indicator pictographs
+
+    environment.systemPackages = [ cfg.package ];
+
+  };
+
+  meta.maintainers = [ lib.maintainers.ehmry ];
+}
