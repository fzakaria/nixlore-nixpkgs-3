From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autorepeat module: init
Date: Fri, 26 Feb 2016 04:39:01 +0000
Message-ID: <13474.patch.df9f228194c0@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474/commits/df9f228194c074c2f4506af1d9a85ab2cf6e5b7c
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sets xserver keyboard autorepeat options to the specified values.

module by @puffnfresh, implementation by @Profpatsch
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/x11/hardware/autorepeat.nix      | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/services/x11/hardware/autorepeat.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c2bcc361c447..3751de7b2455 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -450,6 +450,7 @@
   ./services/x11/display-managers/sddm.nix
   ./services/x11/display-managers/slim.nix
   ./services/x11/hardware/libinput.nix
+  ./services/x11/hardware/autorepeat.nix
   ./services/x11/hardware/multitouch.nix
   ./services/x11/hardware/synaptics.nix
   ./services/x11/hardware/wacom.nix
diff --git a/nixos/modules/services/x11/hardware/autorepeat.nix b/nixos/modules/services/x11/hardware/autorepeat.nix
new file mode 100644
index 000000000000..642bf17e5aa4
--- /dev/null
+++ b/nixos/modules/services/x11/hardware/autorepeat.nix
@@ -0,0 +1,34 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.xserver.autorepeat;
+in {
+  options = {
+    services.xserver.autorepeat.enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Enable setting keyboard repeat rate";
+    };
+
+    services.xserver.autorepeat.delay = mkOption {
+      description = "Delay before repeating keys";
+      default = 660;
+      type = types.int;
+    };
+
+    services.xserver.autorepeat.rate = mkOption {
+      description = "Repeat rate of keys";
+      default = 25;
+      type = types.int;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.xserver.displayManager.xserverArgs = [
+      "-ardelay ${toString cfg.delay}"
+      "-arinterval ${toString cfg.rate}"
+    ];
+  };
+}
