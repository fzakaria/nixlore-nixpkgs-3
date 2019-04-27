From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pazi: init
Date: Sat, 27 Apr 2019 14:40:00 +0000
Message-ID: <60324.patch.4cc097ba8411@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324/commits/4cc097ba8411f10dfc20f6e562770841e52bf282
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mentioned in the #60303 PR
---
 nixos/modules/module-list.nix   |  1 +
 nixos/modules/programs/pazi.nix | 37 +++++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/programs/pazi.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fca4a20eee63..deb0a7189186 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -117,6 +117,7 @@
   ./programs/nm-applet.nix
   ./programs/npm.nix
   ./programs/oblogout.nix
+  ./programs/pazi.nix
   ./programs/plotinus.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
diff --git a/nixos/modules/programs/pazi.nix b/nixos/modules/programs/pazi.nix
new file mode 100644
index 000000000000..0f26d6222d3e
--- /dev/null
+++ b/nixos/modules/programs/pazi.nix
@@ -0,0 +1,37 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.pazi;
+  prg = config.programs;
+
+  initScript = shell: ''
+    eval $(${pkgs.pazi}/bin/pazi init ${shell})
+  '';
+in
+{
+  options = {
+    programs.pazi = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable pazi.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.pazi ];
+
+    programs.bash.interactiveShellInit = initScript "bash";
+    programs.zsh.interactiveShellInit = mkIf prg.zsh.enable initScript "zsh";
+    programs.fish.interactiveShellInit = mkIf prg.fish.enable ''
+      ${pkgs.pazi}/bin/pazi init fish | source
+    '';
+  };
+}
