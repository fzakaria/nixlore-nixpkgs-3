From: "Jaka Hudoklin" <jaka@x-truder.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] modules/hyperv-guest: improvements
Date: Wed, 01 Apr 2020 05:50:58 +0000
Message-ID: <83928.patch.5b28292c8076@nixpkgs.nixlore.dev>
In-Reply-To: <83928@nixpkgs.nixlore.dev>
References: <83928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83928/commits/5b28292c807659f0b6642b8475c1116d34e676a4
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- option to enable xrdp for enchanched session
- option to enable x11
- add hyperv_fb driver for xserver
- add missing sd_mod and sr_mod kernel modules
- load xrdp pulseaudio module on enchanched session mode
---
 nixos/modules/services/networking/xrdp.nix    |  2 +-
 nixos/modules/virtualisation/hyperv-guest.nix | 49 +++++++++++++++++++
 2 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index 0614695d9d51..cd497b753dc2 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -73,7 +73,7 @@ in {
       };
 
       port = mkOption {
-        type = types.int;
+        type = types.either types.int types.str;
         default = 3389;
         description = ''
           Specifies on which port the xrdp daemon listens.
diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index adc2810a9939..cf343688a9d0 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -22,6 +22,18 @@ in {
           Server 2008 R2 or earlier.
         '';
       };
+
+      enchanchedSessionMode = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable enchanched session mode.";
+      };
+
+      x11 = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable x11 graphics.";
+      };
     };
   };
 
@@ -31,9 +43,21 @@ in {
         "hv_balloon" "hv_netvsc" "hv_storvsc" "hv_utils" "hv_vmbus"
       ];
 
+      initrd.availableKernelModules = [
+        "sd_mod" "sr_mod"
+      ];
+
       kernelParams = [
         "video=hyperv_fb:${cfg.videoMode} elevator=noop"
       ];
+
+      kernelModules = [
+        "hv_sock"
+      ];
+
+      blacklistedKernelModules = [
+        "vmw_vsock_vmci_transport"
+      ];
     };
 
     environment.systemPackages = [ config.boot.kernelPackages.hyperv-daemons.bin ];
@@ -53,6 +77,31 @@ in {
       '';
     });
 
+    services.xserver = mkIf cfg.x11 {
+      enable = mkDefault true;
+      modules = [ pkgs.xorg.xf86videofbdev ];
+      videoDrivers = mkOverride 50 [ "hyperv_fb" ];
+    };
+
+    services.xrdp = mkIf cfg.enchanchedSessionMode {
+      enable = mkDefault true;
+      port = mkDefault "vsock://-1:3389";
+      globals = {
+        security_layer = mkDefault "rdp";
+        bitmap_compression = mkDefault false;
+        bulk_compression = mkDefault false;
+        new_cursor = mkDefault false;
+      };
+    };
+
+    hardware.pulseaudio = {
+      extraModules = mkIf cfg.enchanchedSessionMode [ pkgs.pulseaudio-module-xrdp ];
+      extraConfig = ''
+        load-module module-xrdp-sink
+        load-module module-xrdp-source
+      '';
+    };
+
     systemd = {
       packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
 
