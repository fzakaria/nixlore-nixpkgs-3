From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auto display manager: remove
Date: Sat, 30 Apr 2016 04:28:45 +0000
Message-ID: <15096.patch.3d6c83aab2c1@nixpkgs.nixlore.dev>
In-Reply-To: <15096@nixpkgs.nixlore.dev>
References: <15096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15096/commits/3d6c83aab2c11f5c2877b517b2a528e865d37c93
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 -
 .../services/x11/display-managers/auto.nix    | 42 -------------------
 2 files changed, 43 deletions(-)
 delete mode 100644 nixos/modules/services/x11/display-managers/auto.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 17217baf6ac2..d09b61be697d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -467,7 +467,6 @@
   ./services/x11/desktop-managers/none.nix
   ./services/x11/desktop-managers/xfce.nix
   ./services/x11/desktop-managers/xterm.nix
-  #./services/x11/display-managers/auto.nix
   ./services/x11/display-managers/default.nix
   ./services/x11/display-managers/gdm.nix
   ./services/x11/display-managers/kdm.nix
diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
deleted file mode 100644
index 8a6cd89991c9..000000000000
--- a/nixos/modules/services/x11/display-managers/auto.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-
-  dmcfg = config.services.xserver.displayManager;
-  cfg = dmcfg.auto;
-
-in
-
-{
-
-  ###### interface
-
-  options = {
-
-    services.xserver.displayManager.auto = {
-
-      user = mkOption {
-        default = "root";
-        description = "The user account to login automatically.";
-      };
-
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = mkIf (dmcfg.enable == "auto") {
-
-    services.xserver.displayManager.enable = "slim";
-    services.xserver.displayManager.slim = {
-      autoLogin = true;
-      defaultUser = cfg.user;
-    };
-
-  };
-
-}
