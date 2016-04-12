From: "William Casarin" <bill@casarin.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hoogle: add nixos service
Date: Tue, 12 Apr 2016 23:10:31 +0000
Message-ID: <14640.patch.d63fb9977297@nixpkgs.nixlore.dev>
In-Reply-To: <14640@nixpkgs.nixlore.dev>
References: <14640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14640/commits/d63fb99772976722ebd5ac0c767935605d0cd6c9
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/development/hoogle.nix | 68 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 nixos/modules/services/development/hoogle.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a23e787bd08e..87699bac6b4a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -158,6 +158,7 @@
   ./services/desktops/gnome3/tracker.nix
   ./services/desktops/profile-sync-daemon.nix
   ./services/desktops/telepathy.nix
+  ./services/development/hoogle.nix
   ./services/games/ghost-one.nix
   ./services/games/minecraft-server.nix
   ./services/games/minetest-server.nix
diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
new file mode 100644
index 000000000000..27281774b6fc
--- /dev/null
+++ b/nixos/modules/services/development/hoogle.nix
@@ -0,0 +1,68 @@
+{ config, lib, pkgs, ... }:
+
+# services.hoogle = {
+#   enable = true;
+#   packages = hp: with hp; [ text lens ];
+#   haskellPackages = pkgs.haskellPackages;
+# };
+
+with lib;
+
+let
+
+  cfg = config.services.hoogle;
+  ghcWithHoogle = pkgs.haskellPackages.ghcWithHoogle;
+
+in {
+
+  options.services.hoogle = {
+    enable = mkEnableOption "Hoogle Documentation service";
+
+    port = mkOption {
+      type = types.int;
+      default = 8080;
+      description = ''
+        Port number Hoogle will be listening to.
+      '';
+    };
+
+    packages = mkOption {
+      default = hp: [];
+      example = "hp: with hp; [ text lens ]";
+      description = ''
+        A function that returns a list of Haskell packages to generate
+        documentation for.
+
+        The argument will be a Haskell package set provided by the
+        haskellPackages config option.
+      '';
+    };
+
+    haskellPackages = mkOption {
+      description = "Which haskell package set to use.";
+      example = "pkgs.haskellPackages";
+      type = types.attrs;
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.hoogle = {
+      description = "Hoogle Haskell documentation search";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "always";
+        ExecStart =
+          let env = cfg.haskellPackages.ghcWithHoogle cfg.packages;
+              hoogleEnv = pkgs.buildEnv {
+                name = "hoogleServiceEnv";
+                paths = [env];
+              };
+          in ''
+            ${hoogleEnv}/bin/hoogle server --local -p ${toString cfg.port}
+          '';
+      };
+    };
+  };
+
+}
