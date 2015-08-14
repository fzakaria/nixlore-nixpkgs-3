From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixup: add module: nixup-tools
Date: Fri, 14 Aug 2015 12:40:14 +0000
Message-ID: <9250.patch.3deede4a0165@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/3deede4a01659f7a3fe13c6a9623ec1dc747d171
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixup/modules/module-list.nix       |  1 +
 nixup/modules/nixup/nixup-tools.nix | 53 +++++++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 nixup/modules/nixup/nixup-tools.nix

diff --git a/nixup/modules/module-list.nix b/nixup/modules/module-list.nix
index 43d79e41bd10..d7dfba0a063f 100644
--- a/nixup/modules/module-list.nix
+++ b/nixup/modules/module-list.nix
@@ -5,6 +5,7 @@
   ./misc/legacy-nixpkgs-config.nix
   ./nixup/activation.nix
   ./nixup/build.nix
+  ./nixup/nixup-tools.nix
   ./nixup/resource-files.nix
   ./nixup/switch-to-configuration.nix
   ./nixup/systemd.nix
diff --git a/nixup/modules/nixup/nixup-tools.nix b/nixup/modules/nixup/nixup-tools.nix
new file mode 100644
index 000000000000..c34c3d572e92
--- /dev/null
+++ b/nixup/modules/nixup/nixup-tools.nix
@@ -0,0 +1,53 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.nixup-tools;
+
+  managed-packages =
+    let
+      packagesString = if cfg.managed-packages-path == null
+                       then let xdg_config_home_ = builtins.getEnv "XDG_CONFIG_HOME";
+                                xdg_config_home = if xdg_config_home_ == "" then "${builtins.getEnv "HOME"}/.config" else xdg_config_home_;
+                            in
+                            if builtins.pathExists "${xdg_config_home}/nixup/packages.nix"
+                            then readFile (builtins.toPath "${xdg_config_home}/nixup/packages.nix")
+                            else ""
+                       else if builtins.pathExists (builtins.toPath cfg.managed-packages-path)
+                            then readFile (builtins.toPath cfg.managed-packages-path)
+                            else "";
+    in
+      map (x : getAttr x pkgs) (remove "" (map (x: replaceChars ["\n"] [""] x) (splitString "\n" packagesString)));
+
+in
+
+{
+  options = {
+
+    nixup-tools = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Enable special tooling for NixUP.
+        '';
+      };
+      managed-packages-path = mkOption {
+        default = null;
+        type = types.nullOr types.path;
+        description = ''
+          Path of file to include into "user.packages".
+          "null" uses "$XDG_CONFIG_HOME/nixup/packages.nix".
+        '';
+      };
+    };
+  };
+
+  config = {
+
+    user.packages = mkIf cfg.enable ([ pkgs.nixup-tools ] ++ managed-packages);
+
+  };
+}
