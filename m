From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sway-beta module: add configFile option
Date: Sun, 17 Feb 2019 07:53:32 +0000
Message-ID: <55931.patch.ece2be2f9879@nixpkgs.nixlore.dev>
In-Reply-To: <55931@nixpkgs.nixlore.dev>
References: <55931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55931/commits/ece2be2f98796b8cbccf195bc4d4f18714093811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway-beta.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
index 3c235de0ce63..fc16c571da67 100644
--- a/nixos/modules/programs/sway-beta.nix
+++ b/nixos/modules/programs/sway-beta.nix
@@ -18,7 +18,9 @@ let
       export DBUS_SESSION_BUS_ADDRESS
       exec ${swayPackage}/bin/sway "$@"
     else
-      exec ${pkgs.dbus}/bin/dbus-run-session ${swayPackage}/bin/sway "$@"
+      exec ${pkgs.dbus}/bin/dbus-run-session ${swayPackage}/bin/sway "$@" ${optionalString (cfg.configFile != null)
+        "-c \"${cfg.configFile}\""
+      }
     fi
   '';
   swayJoined = pkgs.symlinkJoin {
@@ -31,6 +33,15 @@ in {
       Sway, the i3-compatible tiling Wayland compositor. This module will be removed after the final release of Sway 1.0
     '';
 
+    configFile = mkOption {
+      default     = null;
+      type        = with types; nullOr path;
+      description = ''
+        Path to the sway configuration file.
+        If left at the default value, $HOME/.sway/config will be used.
+      '';
+    };
+
     package = mkOption {
       type = types.package;
       default = pkgs.sway-beta;
