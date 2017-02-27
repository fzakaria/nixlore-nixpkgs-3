From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add a service for generating wallpapers
Date: Mon, 27 Feb 2017 06:50:07 +0000
Message-ID: <23231.patch.b470eb9ce70f@nixpkgs.nixlore.dev>
In-Reply-To: <23231@nixpkgs.nixlore.dev>
References: <23231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23231/commits/b470eb9ce70fd4bb6b5518f0d276c8e425472578
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service will generate a new wallpaper using my "FractalArt"
haskell package.

To enable the service add

```
services.fractalart.enabled = true;
```

to your configuration.nix
---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/x11/fractalart.nix | 37 +++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/services/x11/fractalart.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8ec985acae3b..8caa02fdc3b2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -569,6 +569,7 @@
   ./services/x11/display-managers/lightdm.nix
   ./services/x11/display-managers/sddm.nix
   ./services/x11/display-managers/slim.nix
+  ./services/x11/fractalart.nix
   ./services/x11/hardware/libinput.nix
   ./services/x11/hardware/multitouch.nix
   ./services/x11/hardware/synaptics.nix
diff --git a/nixos/modules/services/x11/fractalart.nix b/nixos/modules/services/x11/fractalart.nix
new file mode 100644
index 000000000000..757d476b0186
--- /dev/null
+++ b/nixos/modules/services/x11/fractalart.nix
@@ -0,0 +1,37 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.fractalart;
+in {
+  options.services.fractalart = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = "Enable FractalArt for generating colorful wallpapers on login";
+    };
+
+    width = mkOption {
+      type = types.int;
+      default = 1920;
+      description = "Screen width";
+    };
+
+    height = mkOption {
+      type = types.int;
+      default = 1080;
+      description = "Screen height";
+    };
+  };
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.haskellPackages.FractalArt ];
+    systemd.user.services.fractalart = {
+      before = [ "display-manager.service" ];
+      wantedBy = [ "default.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.haskellPackages.FractalArt}/bin/FractalArt -w ${toString cfg.width} -h ${toString cfg.height} -f .background-image";
+      };
+    };
+  };
+}
