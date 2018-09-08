From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] services.i8kmon: Init
Date: Sat, 08 Sep 2018 20:16:01 +0000
Message-ID: <46390.patch.71592dbfccd6@nixpkgs.nixlore.dev>
In-Reply-To: <46390@nixpkgs.nixlore.dev>
References: <46390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46390/commits/71592dbfccd637166f8e118f1cb2e9445eed9398
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service for controlling the fans on Dell laptops.
---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/hardware/i8kmon.nix | 137 +++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/hardware/i8kmon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index af630178a919..2649b580982b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -272,6 +272,7 @@
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
   ./services/hardware/irqbalance.nix
+  ./services/hardware/i8kmon.nix
   ./services/hardware/lcd.nix
   ./services/hardware/lirc.nix
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/services/hardware/i8kmon.nix b/nixos/modules/services/hardware/i8kmon.nix
new file mode 100644
index 000000000000..7c7454e94f60
--- /dev/null
+++ b/nixos/modules/services/hardware/i8kmon.nix
@@ -0,0 +1,137 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.i8kmon;
+
+in {
+
+  options = {
+
+    services.i8kmon = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable i8kmon, fan controller for Dell laptops.
+          *ATTENTION* Use at your own risk, as misconfiguration can lead to hardware damage.
+        '';
+      };
+
+      state0 = mkOption {
+        type = types.str;
+        default = "{0 0} \-1 60 \-1 65";
+        description = ''
+          {LEFTFANSTATE RIGHTFANSTATE} LOWONAC HIGHONAC LOWONBATTERY HIGHONBATTERY
+          LEFTFANSTATE 0 disabled, 1 enabled, - fan missing
+          RIGHTFANSTATE 0 disabled, 1 enabled, - fan missing
+	  LOWON{AC,BATTERY} low threshold on state 0, must be '\-1'.
+          HIGHON{AC,BATTERY} maximum threshold on state 0.
+          Read the i8kmon manpage for more information about these values.
+        '';
+      };
+
+      state1 = mkOption {
+        type = types.str;
+        default = "{1 0} 50 70 55 75";
+        description = ''
+          {LEFTFANSTATE RIGHTFANSTATE} LOWONAC HIGHONAC LOWONBATTERY HIGHONBATTERY
+          LEFTFANSTATE 0 disabled, 1 enabled, - fan missing
+          RIGHTFANSTATE 0 disabled, 1 enabled, - fan missing
+	  LOWON{AC,BATTERY} low threshold on state 1.
+          HIGHON{AC,BATTERY} maximum threshold on state 1.
+          Read the i8kmon manpage for more information about these values.
+        '';
+      };
+
+      state2 = mkOption {
+        type = types.str;
+        default = "{1 1} 60 80 65 85";
+        description = ''
+          {LEFTFANSTATE RIGHTFANSTATE} LOWONAC HIGHONAC LOWONBATTERY HIGHONBATTERY
+          LEFTFANSTATE 0 disabled, 1 enabled, - fan missing
+          RIGHTFANSTATE 0 disabled, 1 enabled, - fan missing
+	  LOWON{AC,BATTERY} low threshold on state 2.
+          HIGHON{AC,BATTERY} maximum threshold on state 2.
+          Read the i8kmon manpage for more information about these values.
+        '';
+      };
+
+      state3 = mkOption {
+        type = types.str;
+        default = "{2 2} 70 128 75 128";
+        description = ''
+          {LEFTFANSTATE RIGHTFANSTATE} LOWONAC HIGHONAC LOWONBATTERY HIGHONBATTERY
+          LEFTFANSTATE 0 disabled, 1 enabled, - fan missing
+          RIGHTFANSTATE 0 disabled, 1 enabled, - fan missing
+	  LOWON{AC,BATTERY} low threshold on state 3.
+          HIGHON{AC,BATTERY} maximum threshold on state 3, must be '128'.
+          Read the i8kmon manpage for more information about these values.
+        '';
+      };
+
+      leftspeed = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          STATE0SPEED STATE1SPEED STATE2SPEED STATE3SPEED
+          Speed values of the left fan at the states 0 - 3.
+          Example: '0 1000 2000 3000'
+          If the values are not given, i8kmon will probe these values (turns fan on at maximum).
+        '';
+      };
+
+      rightspeed = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          STATE0SPEED STATE1SPEED STATE2SPEED STATE3SPEED
+          Speed values of the right fan at the states 0 - 3.
+          Example: '0 1000 2000 3000'
+          If the values are not given, i8kmon will probe these values (turns fan on at maximum).
+        '';
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.dell-bios-fan-control pkgs.i8kutils ];
+
+    environment.etc = {
+      "i8kmon.conf" = {
+        source = pkgs.writeText "i8kmon.conf" ''
+          set config(0) {${cfg.state0}}
+          set config(1) {${cfg.state1}}
+          set config(2) {${cfg.state2}}
+          set config(3) {${cfg.state3}}
+
+          ${lib.optionalString (cfg.leftspeed != null) ''set status(leftspeed) "${cfg.leftspeed}"''}
+          ${lib.optionalString (cfg.rightspeed != null) ''set status(rightspeed) "${cfg.rightspeed}"''}
+        '';
+      };
+    };
+
+    systemd.services.i8kmon = {
+      description = "i8kmon";
+      wantedBy = [ "multi-user.target" ];
+      unitConfig = {
+        ConditionPathExists = [ "/proc/i8k" ];
+      };
+      serviceConfig = {
+        ExecStartPre = "${pkgs.dell-bios-fan-control}/bin/dell-bios-fan-control 0";
+        ExecStopPost = "${pkgs.dell-bios-fan-control}/bin/dell-bios-fan-control 1";
+        ExecStart = "${pkgs.i8kutils}/bin/i8kmon -nc";
+        Restart = "always";
+        RestartSec = 5;
+      };
+    };
+
+  };
+
+}
