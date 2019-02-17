From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sway module: add configFile option
Date: Sun, 17 Feb 2019 07:53:31 +0000
Message-ID: <55931.patch.6fed734ffccb@nixpkgs.nixlore.dev>
In-Reply-To: <55931@nixpkgs.nixlore.dev>
References: <55931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55931/commits/6fed734ffccbf3e6f05a366131a3476abcdec209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/sway.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index b3847db8cd9c..53896984a978 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -18,7 +18,9 @@ let
       export DBUS_SESSION_BUS_ADDRESS
       exec sway-setcap "$@"
     else
-      exec ${pkgs.dbus}/bin/dbus-run-session sway-setcap "$@"
+      exec ${pkgs.dbus}/bin/dbus-run-session sway-setcap "$@" ${optionalString (cfg.configFile != null)
+        "-c \"${cfg.configFile}\""
+      }
     fi
   '';
   swayJoined = pkgs.symlinkJoin {
@@ -33,6 +35,15 @@ in {
       If you call "sway" with any parameters the extraSessionCommands won't be
       executed and Sway won't be launched with dbus-launch'';
 
+    configFile = mkOption {
+      default     = null;
+      type        = with types; nullOr path;
+      description = ''
+        Path to the sway configuration file.
+        If left at the default value, $HOME/.sway/config will be used.
+      '';
+    };
+
     extraSessionCommands = mkOption {
       type = types.lines;
       default = "";
