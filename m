From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amdgpu-fan: init
Date: Sat, 25 Jan 2020 16:40:07 +0000
Message-ID: <78474.patch.1c789b1c29bc@nixpkgs.nixlore.dev>
In-Reply-To: <78474@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474/commits/1c789b1c29bc5eac120f22b4421ab3c1e39848f3
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/hardware/amdgpu-fan.nix  | 73 +++++++++++++++++++
 2 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/services/hardware/amdgpu-fan.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6734929b9d4e..40de4ae3e8d8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -332,6 +332,7 @@
   ./services/games/terraria.nix
   ./services/hardware/acpid.nix
   ./services/hardware/actkbd.nix
+  ./services/hardware/amdgpu-fan.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
diff --git a/nixos/modules/services/hardware/amdgpu-fan.nix b/nixos/modules/services/hardware/amdgpu-fan.nix
new file mode 100644
index 000000000000..5bdff6b2bfc1
--- /dev/null
+++ b/nixos/modules/services/hardware/amdgpu-fan.nix
@@ -0,0 +1,73 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let
+  cfg = config.services.amdgpu-fan;
+  pkg = pkgs.amdgpu-fan;
+  amdgpuFanConfigFile = pkgs.writeText "amdgpu-fan.yml" ''
+    # speed matrix
+    # -[temp(*C), speed(0-100%)]
+    ${cfg.speed_matrix}
+
+    # optional list of cards
+    ${cfg.cards}
+  '';
+
+in
+{
+
+  options.services.amdgpu-fan = {
+    enable = mkEnableOption "Python daemon for controlling the fans on amdgpu cards";
+
+    speed_matrix = mkOption {
+      type = types.lines;
+      default = ''
+        - [0, 0]
+        - [40, 30]
+        - [60, 50]
+        - [80, 100]
+      '';
+      example = ''
+        - [0, 0]
+        - [20, 20]
+        - [40, 60]
+        - [60, 100]
+      '';
+      description = ''
+            Define fan speed for different temperatures using a speed matrix
+      '';
+    };
+
+    cards = mkOption {
+      type = types.lines;
+      default = "";
+      example = ''
+        cards:
+        - card0
+      '';
+      description = ''
+            Define cards that can be controlled. This can be any card returned from:
+            `ls /sys/class/drm | grep "^card[[:digit:]]$"`
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkg ];
+    environment.etc."amdgpu-fan.yml".source = amdgpuFanConfigFile;
+
+    systemd.services.amdgpu-fan =  {
+      description = "amdgpu fan controller";
+      wantedBy = [ "default.target" ];
+      serviceConfig = {
+        ExecStart = "${pkg}/bin/amdgpu-fan";
+        Restart = "always";
+      };
+      restartTriggers = [ amdgpuFanConfigFile ];
+    };
+
+  };
+}
+
+
