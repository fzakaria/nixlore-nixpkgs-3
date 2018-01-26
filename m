From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules/nvidia-optimus: add enable stub
Date: Fri, 26 Jan 2018 06:26:24 +0000
Message-ID: <34282.patch.747dee8fcd61@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282/commits/747dee8fcd611d7fab381ad1b3e8b931d2f70807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix       | 50 +++++++++++++------
 .../services/hardware/nvidia-optimus.nix      | 15 ++++--
 2 files changed, 46 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 50c085dd7ee2..3653216e2b98 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -1,26 +1,24 @@
 # This module provides the proprietary NVIDIA X11 / OpenGL drivers.
 
-{ config, lib, pkgs, pkgs_i686, ... }:
+{ config, lib, pkgs, pkgs_i686, options, ... }:
 
 with lib;
 
 let
 
+  cfg = config.hardware.video.nvidia;
   drivers = config.services.xserver.videoDrivers;
 
-  # FIXME: should introduce an option like
-  # ‘hardware.video.nvidia.package’ for overriding the default NVIDIA
-  # driver.
   nvidiaForKernel = kernelPackages:
-    if elem "nvidia" drivers then
+    if elem "nvidia" cfg.package then
         kernelPackages.nvidia_x11
-    else if elem "nvidiaBeta" drivers then
+    else if elem "nvidiaBeta" cfg.package then
         kernelPackages.nvidia_x11_beta
-    else if elem "nvidiaLegacy173" drivers then
+    else if elem "nvidiaLegacy173" cfg.package then
       kernelPackages.nvidia_x11_legacy173
-    else if elem "nvidiaLegacy304" drivers then
+    else if elem "nvidiaLegacy304" cfg.package then
       kernelPackages.nvidia_x11_legacy304
-    else if elem "nvidiaLegacy340" drivers then
+    else if elem "nvidiaLegacy340" cfg.package then
       kernelPackages.nvidia_x11_legacy340
     else null;
 
@@ -28,17 +26,32 @@ let
   nvidia_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override { libsOnly = true; kernel = null; };
 
   nvidiaPackage = nvidia: pkgs:
-    if !nvidia.useGLVND then nvidia.out
+    assert config.hardware.opengl.useGLVND -> nvidia.useGLVND;
+    if !nvidia.useGLVND || config.hardware.opengl.useGLVND then nvidia.out
     else pkgs.buildEnv {
       name = "nvidia-libs";
       paths = [ pkgs.libglvnd nvidia.out ];
     };
 
+  package = nvidiaPackage nvidia_x11 pkgs;
+  package32 = nvidiaPackage nvidia_libs32 pkgs_i686;
+
   enabled = nvidia_x11 != null;
+  optimus = config.hardware.nvidiaOptimus.enable;
 in
 
 {
 
+  options = {
+    hardware.video.nvidia.package = options.services.xserver.videoDrivers // {
+      default = drivers;
+      description = ''
+        Package to use. One of nvidia, nvidiaBeta, nvidiaLegacy173,
+        nvidiaLegacy304, nvidiaLegacy340.
+      '';
+    };
+  };
+
   config = mkIf enabled {
     assertions = [
       {
@@ -47,10 +60,10 @@ in
       }
     ];
 
-    services.xserver.drivers = singleton
+    services.xserver.drivers = optional (!optimus)
       { name = "nvidia"; modules = [ nvidia_x11.bin ]; libPath = [ nvidia_x11 ]; };
 
-    services.xserver.screenSection =
+    services.xserver.screenSection = optionalString (!optimus)
       ''
         Option "RandRRotation" "on"
       '';
@@ -59,8 +72,13 @@ in
       source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
     };
 
-    hardware.opengl.package = nvidiaPackage nvidia_x11 pkgs;
-    hardware.opengl.package32 = nvidiaPackage nvidia_libs32 pkgs_i686;
+    hardware.opengl = if (!optimus) then {
+      inherit package package32;
+    } else {
+      useGLVND = true;
+      extraPackages = singleton package;
+      extraPackages32 = singleton package32;
+    };
 
     environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
       ++ lib.filter (p: p != null) [ nvidia_x11.persistenced ];
@@ -68,8 +86,8 @@ in
     boot.extraModulePackages = [ nvidia_x11.bin ];
 
     # nvidia-uvm is required by CUDA applications.
-    boot.kernelModules = [ "nvidia-uvm" ] ++
-      lib.optionals config.services.xserver.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ];
+    boot.kernelModules = optionals (!optimus) ([ "nvidia-uvm" ] ++
+      lib.optionals config.services.xserver.enable [ "nvidia" "nvidia_modeset" "nvidia_drm" ]);
 
 
     # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
diff --git a/nixos/modules/services/hardware/nvidia-optimus.nix b/nixos/modules/services/hardware/nvidia-optimus.nix
index 9fe4021c4247..56dad8ef7f17 100644
--- a/nixos/modules/services/hardware/nvidia-optimus.nix
+++ b/nixos/modules/services/hardware/nvidia-optimus.nix
@@ -1,6 +1,9 @@
 { config, pkgs, lib, ... }:
 
-let kernel = config.boot.kernelPackages; in
+let
+  kernel = config.boot.kernelPackages;
+  cfg = config.hardware.nvidiaOptimus;
+in
 
 {
 
@@ -17,13 +20,19 @@ let kernel = config.boot.kernelPackages; in
       '';
     };
 
+    hardware.nvidiaOptimus.enable = lib.mkOption {
+      default = false;
+      type = lib.types.bool;
+      internal = true;
+    };
+
   };
 
 
   ###### implementation
 
-  config = lib.mkIf config.hardware.nvidiaOptimus.disable {
-    boot.blacklistedKernelModules = ["nouveau" "nvidia" "nvidiafb"];
+  config = lib.mkIf (cfg.disable || cfg.enable) {
+    boot.blacklistedKernelModules = ["nouveau" "nvidia" "nvidiafb" "nvidia-drm"];
     boot.kernelModules = [ "bbswitch" ];
     boot.extraModulePackages = [ kernel.bbswitch ];
 
