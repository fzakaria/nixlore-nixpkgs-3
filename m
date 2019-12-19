From: "Chuck" <chuck@intelligence.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xidlehook: Extra options for drop-in compatibility with xautolock
Date: Thu, 19 Dec 2019 20:26:31 +0000
Message-ID: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
In-Reply-To: <76063@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063/commits/d7a0d87f7e0ddab998884ac247f47927d18c9595
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omitted: `nowlocker`, which has no counterpart in xidlehook, and was
usually just set to the same value as `locker`.
---
 nixos/modules/services/x11/xidlehook.nix | 135 ++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
index e002a9b860eb..ba8b67a65326 100644
--- a/nixos/modules/services/x11/xidlehook.nix
+++ b/nixos/modules/services/x11/xidlehook.nix
@@ -8,6 +8,16 @@ in {
     services.xserver.xidlehook = {
       enable = mkEnableOption "xidlehook";
       timers = mkOption {
+        description = ''
+          List of timers.
+
+          Most other xidlehook options adjust the default value of this option;
+          if this option is set directly, most other xidlehook options have no effect.
+          This is done to maintain drop-in compatibility with the xautolock module
+          for folks that already have xautolock set up the way they like it.
+          If you don't have an existing xautolock config, you may prefer the
+          simplicity of xidlehook's one-list-of-timers interface.
+       '';
        # This is upstream's example: Dim the screen after 60 seconds, undim if user becomes active
        example = literalExample ''
           [
@@ -78,12 +88,118 @@ in {
           <command>xidlehook</command>.
         '';
       };
+
+
+      # Options for drop-in compatibility with xautolock
+
+      enableNotifier = mkEnableOption "xidlehook.notify" // {
+        description = ''
+          This publishes a notification before the autolock.
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      time = mkOption {
+        default = 15;
+        type = types.int;
+
+        description = ''
+          Idle time (in minutes) to wait until xidlehook locks the computer.
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      locker = mkOption {
+        default = "${pkgs.xlockmore}/bin/xlock"; # default according to `man xautolock`
+        example = literalExample ''
+          "''${pkgs.i3lock}/bin/i3lock -i /path/to/img"
+        '';
+        type = types.str;
+
+        description = ''
+          The script to use when automatically locking the computer.
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      notify = mkOption {
+        default = 10;
+        type = types.int;
+
+        description = ''
+          Time (in seconds) before the actual lock when the notification about the pending lock should be published.
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      notifier = mkOption {
+        default = null;
+        example = literalExample ''
+          "''${pkgs.libnotify}/bin/notify-send \"Locking in ''${toString cfg.notify} seconds\""
+        '';
+        type = types.nullOr types.str;
+
+        description = ''
+          Notification script to be used to warn about the pending autolock.
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      killer = mkOption {
+        default = null; # default according to `man xautolock` is none
+        example = literalExample ''
+          "''${pkgs.systemd}/bin/systemctl suspend"
+        '';
+        type = types.nullOr types.str;
+
+        description = ''
+          The script to use when nothing has happend for as long as <option>killtime</option>
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
+
+      killtime = mkOption {
+        default = 20; # default according to `man xautolock`
+        type = types.int;
+
+        description = ''
+          Minutes xidlehook waits until it executes the script specified in <option>killer</option>
+
+          This option is for xautolock-configuration compatibility and has no effect if
+          services.xserver.xidlehook.timers is set directly.
+        '';
+      };
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.systemPackages = with pkgs; [ xidlehook ];
-    systemd.user.services.xidlehook = {
+  config = {
+    services.xserver.xidlehook.timers = mkDefault (
+      (optional cfg.enableNotifier {
+        duration = cfg.time * 60 - cfg.notify;
+        command = cfg.notifier;
+      }) ++ [{
+        duration = if cfg.enableNotifier then cfg.notify else cfg.time * 60;
+        command = cfg.locker;
+      }] ++ (optional (cfg.killer != null) {
+        duration = (cfg.killtime - cfg.time) * 60;
+        command = cfg.killer;
+      }));
+
+    environment.systemPackages = optional cfg.enable pkgs.xidlehook;
+
+    systemd.user.services.xidlehook = mkIf cfg.enable {
       description = "xidlehook service";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
@@ -99,12 +215,21 @@ in {
         Restart = "always";
       };
     };
-    assertions = (map (timer: {
+
+    assertions = optionals cfg.enable (map (timer: {
       assertion = builtins.substring 0 1 timer.command == "/";
       message = "Please specify canonical paths for `services.xserver.xidlehook.timers` commands";
     }) cfg.timers) ++ (map (timer: {
       assertion = (timer.canceller or "") != "" -> builtins.substring 0 1 timer.canceller == "/";
       message = "Please specify canonical paths for `services.xserver.xidlehook.timers` cancellers";
-    }) cfg.timers);
+    }) cfg.timers) ++ [{
+      assertion = cfg.enableNotifier -> cfg.notifier != null;
+      message = "When enabling the notifier for xidlehook, you also need to specify the notify script";
+    }] ++ (lib.forEach [ "locker" "notifier" "killer" ]
+      (option: {
+        assertion = cfg.${option} != null -> builtins.substring 0 1 cfg.${option} == "/";
+        message = "Please specify a canonical path for `services.xserver.xidlehook.${option}`";
+      })
+    );
   };
 }
