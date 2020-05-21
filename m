From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] day-night-plasma-wallpapers.service: Init
Date: Thu, 21 May 2020 20:34:12 +0000
Message-ID: <88542.patch.d10b125f6c6e@nixpkgs.nixlore.dev>
In-Reply-To: <88542@nixpkgs.nixlore.dev>
References: <88542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88542/commits/d10b125f6c6e563c5a415811ad38f7621d8995a8
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plasma-5/day-night-plasma-wallpapers.nix  | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 nixos/modules/services/desktops/plasma-5/day-night-plasma-wallpapers.nix

diff --git a/nixos/modules/services/desktops/plasma-5/day-night-plasma-wallpapers.nix b/nixos/modules/services/desktops/plasma-5/day-night-plasma-wallpapers.nix
new file mode 100644
index 000000000000..674809350e5f
--- /dev/null
+++ b/nixos/modules/services/desktops/plasma-5/day-night-plasma-wallpapers.nix
@@ -0,0 +1,60 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.day-night-plasma-wallpapers;
+in {
+
+  options.services.day-night-plasma-wallpapers = {
+    enable = mkEnableOption "Day-Night Plasma Wallpapers, a software to update your wallpaper according to the day light";
+
+    install = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to install a user service for Day-Night.
+      '';
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.day-night-plasma-wallpapers;
+      defaultText = "pkgs.day-night-plasma-wallpapers";
+      description = "Day-night-plasma-wallpapers derivation to use.";
+    };
+
+    path = mkOption {
+      type = types.listOf types.path;
+      default = [];
+      example = literalExample "[ pkgs.bash pkgs.day-night-plasma-wallpapers ]";
+      description = "List of derivations to put in path.";
+    };
+
+    onCalendar = mkOption {
+      type = types.str;
+      default = "=*-*-* 16:00:00"; # Run at 4 pm everyday (16h)
+      description = "When in the evening do you want your wallpaper to go to bed. Default is at 4 pm. See systemd.time(7) for more information about the format.";
+    };
+  };
+
+  config = mkIf (cfg.enable || cfg.install) {
+    systemd.user.services.day-night-plasma-wallpapers = {
+      description = "Day-night-plasma-wallpapers: a software to update your wallpaper according to the day light";
+      serviceConfig = {
+        Type      = "oneshot";
+        ExecStart = "${cfg.package}/bin/update-day-night-plasma-wallpapers.sh";
+      };
+      path = cfg.path;
+    };
+    environment.systemPackages = [ cfg.package ];
+    systemd.user.timers.day-night-plasma-wallpapers = {
+      description = "Day-night-plasma-wallpapers timer";
+      timerConfig = {
+        Unit = "day-night-plasma-wallpapers.service";
+        OnCalendar = cfg.onCalendar;
+        Persistent = "true";
+      };
+    };
+  };
+}
