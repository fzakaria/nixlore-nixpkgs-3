From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] gnustep: remove gdnc service
Date: Wed, 06 Jul 2016 20:14:12 +0000
Message-ID: <16762.patch.08ce2d9d4071@nixpkgs.nixlore.dev>
In-Reply-To: <16762@nixpkgs.nixlore.dev>
References: <16762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16762/commits/08ce2d9d4071131e37eeb45ef4f2a585e0af0bc8
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdnc is a user process and can't be made into a NixOS module very
easily. It can still be put in the user's login script. According to the
GNUstep documentation it will be started as soon as it is needed.
---
 nixos/modules/module-list.nix       |  1 -
 nixos/modules/services/x11/gdnc.nix | 31 -----------------------------
 2 files changed, 32 deletions(-)
 delete mode 100644 nixos/modules/services/x11/gdnc.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c5462083fa9..41615a8a9dc3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -498,7 +498,6 @@
   ./services/x11/hardware/multitouch.nix
   ./services/x11/hardware/synaptics.nix
   ./services/x11/hardware/wacom.nix
-  ./services/x11/gdnc.nix
   ./services/x11/redshift.nix
   ./services/x11/window-managers/awesome.nix
   #./services/x11/window-managers/compiz.nix
diff --git a/nixos/modules/services/x11/gdnc.nix b/nixos/modules/services/x11/gdnc.nix
deleted file mode 100644
index 965776e359f5..000000000000
--- a/nixos/modules/services/x11/gdnc.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ config, lib, pkgs, ... }:
-with lib;
-
-let
-  cfg = config.services.gdnc;
-in {
-  options = {
-    services.gdnc.enable = mkEnableOption "Enable gdnc, the GNUstep distributed notification center";
-  };
-  config = mkIf cfg.enable {
-    assertions = singleton {
-      assertion = config.services.gdnc.enable -> config.services.gdomap.enable;
-      message = "Cannot start gdnc without starting gdomap";
-    };
-    environment.systemPackages = [ pkgs.gnustep.make pkgs.gnustep.base ];
-    systemd.services.gdnc = {
-      path = [ pkgs.gnustep.base ];
-      description = "gdnc: GNUstep distributed notification center";
-      requires = [ "gdomap.service" ];
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        ExecStart = ''
-          ${pkgs.gnustep.base}/bin/gdnc -f
-	'';
-        Restart = "always";
-	RestartSec = 10;
-	TimeoutStartSec = "30";
-      };
-    };
-  };
-}
