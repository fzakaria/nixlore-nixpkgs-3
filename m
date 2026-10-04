From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nvidia: update the consumers of the driver branch
Date: Sun, 04 Oct 2026 15:02:20 +0000
Message-ID: <570177.patch.aa4efdf018d7@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/aa4efdf018d7422b4613c4ce88d2f3760b2a9229
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150220.-_4h3jpW915m6q1yZ_Si2kxQz7lVkTT3keTG7chGXX4@z>

hardware.nvidia.package is a branch now, so every consumer has to name the
driver it wants instead of using the option as the package. The driver packages
are also available from pkgs.nvidiaPackages, without a kernel.

The nvidia_x11 aliases in linux-kernels.nix still work and return the branch's
driver, with the tools and kernel modules in its passthru, so a package that
only wanted the driver needs no change. The adjustments here are the ones that
read an output, a kernel module or a tool from the old package. The
boot.extraModulePackages example in system/boot/kernel.nix and the
boot.kernelPackages description used an alias whose name no longer says where
the module lives.

Assisted-by: omp:Space Bunny Alpha
---
 nixos/doc/manual/configuration/x-windows.chapter.md       | 6 +++---
 nixos/modules/hardware/video/bumblebee.nix                | 4 +---
 nixos/modules/programs/nix-required-mounts.nix            | 4 ++--
 nixos/modules/programs/wayland/sway.nix                   | 4 ++--
 nixos/modules/services/computing/boinc/client.nix         | 2 +-
 .../hardware/nvidia-container-toolkit/default.nix         | 4 ++--
 nixos/modules/services/misc/mesh-llm.nix                  | 4 +++-
 nixos/modules/services/monitoring/beszel-agent.nix        | 2 +-
 .../monitoring/prometheus/exporters/nvidia-gpu.nix        | 4 ++--
 nixos/modules/services/video/frigate.nix                  | 2 +-
 nixos/modules/system/boot/kernel.nix                      | 6 +++---
 nixos/tests/nvidia-container-toolkit.nix                  | 2 +-
 .../networking/cluster/k3s/docs/examples/NVIDIA.md        | 2 +-
 pkgs/by-name/bu/bumblebee/package.nix                     | 6 +++---
 pkgs/by-name/gl/gl-gsync-demo/package.nix                 | 4 ++--
 pkgs/by-name/gw/gwe/package.nix                           | 8 ++++----
 pkgs/by-name/li/libvibrant/package.nix                    | 4 ++--
 pkgs/by-name/ma/mangohud/package.nix                      | 6 +++---
 pkgs/by-name/nv/nvfancontrol/package.nix                  | 4 ++--
 pkgs/by-name/pr/primus-lib/package.nix                    | 4 ++--
 pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix      | 6 +++---
 pkgs/by-name/xf/xfce4-sensors-plugin/package.nix          | 6 +++---
 pkgs/by-name/xp/xpraWithNvenc/package.nix                 | 4 ++--
 .../desktops/pantheon/apps/elementary-monitor/default.nix | 4 ++--
 pkgs/development/haskell-modules/configuration-nix.nix    | 2 +-
 25 files changed, 52 insertions(+), 52 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index ab0f50166333..2fcfdae8ee48 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -216,9 +216,9 @@ If you have an older card, you may have to use one of the legacy drivers:
 
 ```nix
 {
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_390;
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_340;
+  hardware.nvidia.package = pkgs.nvidiaPackages.legacy_470;
+  hardware.nvidia.package = pkgs.nvidiaPackages.legacy_390;
+  hardware.nvidia.package = pkgs.nvidiaPackages.legacy_340;
 }
 ```
 
diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index 3aebc4a800f5..32a563a06da7 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -94,9 +94,7 @@ in
     boot.kernelModules = lib.optional useBbswitch "bbswitch";
     boot.extraModulePackages =
       lib.optional useBbswitch kernel.bbswitch
-      ++ lib.optional useNvidia (
-        if config.hardware.nvidia.open == true then kernel.nvidia_x11.open else kernel.nvidia_x11.mod
-      );
+      ++ lib.optional useNvidia config.hardware.nvidia.kernelModules;
 
     environment.systemPackages = [
       bumblebee
diff --git a/nixos/modules/programs/nix-required-mounts.nix b/nixos/modules/programs/nix-required-mounts.nix
index 9e8073c4d3ae..2ac404c82c4f 100644
--- a/nixos/modules/programs/nix-required-mounts.nix
+++ b/nixos/modules/programs/nix-required-mounts.nix
@@ -57,9 +57,9 @@ let
     # mesa:
     config.hardware.graphics.package
 
-    # nvidia_x11, etc:
+    # nvidia, etc:
   ]
-  ++ config.hardware.graphics.extraPackages; # nvidia_x11
+  ++ config.hardware.graphics.extraPackages; # nvidia
 
   defaults = {
     nvidia-gpu.onFeatures = package.allowedPatterns.nvidia-gpu.onFeatures;
diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 6284162f2a3d..6967124693ab 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -143,10 +143,10 @@ in
           lib.mkIf
             (
               (lib.elem "nvidia" config.services.xserver.videoDrivers)
-              && (lib.versionOlder (lib.versions.major (lib.getVersion config.hardware.nvidia.package)) "551")
+              && (lib.versionOlder (lib.versions.major (lib.getVersion config.hardware.nvidia.package.driver)) "551")
             )
             [
-              "Using Sway with Nvidia driver version <= 550 may result in a broken system. Configure hardware.nvidia.package to use a newer version."
+              "Using Sway with Nvidia driver version <= 550 may result in a broken system. Configure hardware.nvidia.branch (or hardware.nvidia.package) to use a newer version."
             ];
 
         environment = {
diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index a91beca21ec5..4794d1a8910d 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -68,7 +68,7 @@ in
         - {var}`pkgs.ocl-icd`:
           OpenCL infrastructure library. Required by BOINC projects that
           use OpenCL, in addition to a device-specific OpenCL driver.
-        - {var}`pkgs.linuxPackages.nvidia_x11`:
+        - {var}`pkgs.nvidiaPackages.stable.driver`:
           Provides CUDA libraries. Required by BOINC projects that use
           CUDA. Note that this requires an NVIDIA graphics device to be
           present on the system.
diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
index cd5440e723f0..bb58f788f921 100644
--- a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
+++ b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
@@ -258,7 +258,7 @@
 
         nvidia-container-toolkit.mounts =
           let
-            nvidia-driver = config.hardware.nvidia.package;
+            nvidia-driver = config.hardware.nvidia.package.driver;
           in
           (lib.mkMerge [
             [
@@ -346,7 +346,7 @@
                   extraArgs
                   ;
                 nvidia-container-toolkit = config.hardware.nvidia-container-toolkit.package;
-                nvidia-driver = config.hardware.nvidia.package;
+                nvidia-driver = config.hardware.nvidia.package.driver;
               };
             in
             lib.getExe script;
diff --git a/nixos/modules/services/misc/mesh-llm.nix b/nixos/modules/services/misc/mesh-llm.nix
index ef7a73e598ce..73b1968b3810 100644
--- a/nixos/modules/services/misc/mesh-llm.nix
+++ b/nixos/modules/services/misc/mesh-llm.nix
@@ -130,7 +130,9 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       # MeshLLM asks nvidia-smi for the NVIDIA GPUs and their compute capability.
-      path = lib.optional config.hardware.nvidia.enabled (lib.getBin config.hardware.nvidia.package);
+      path = lib.optional config.hardware.nvidia.enabled (
+        lib.getBin config.hardware.nvidia.package.driver
+      );
 
       environment = {
         # MeshLLM keeps its identity, configuration and model cache in HOME.
diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index 2c83ef1b3a5b..1b321175473d 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -23,7 +23,7 @@ let
       systemCalls = [ "perf_event_open" ];
     };
     "nvidia-smi" = {
-      package = lib.getBin config.hardware.nvidia.package;
+      package = lib.getBin config.hardware.nvidia.package.driver;
       deviceAllow = [ "char-nvidia* rw" ];
     };
     "nvml" = {
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
index 12537816ef07..0ec4948b849a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nvidia-gpu.nix
@@ -42,9 +42,9 @@ in
           };
           "nvidia-smi-command" = mkOption {
             type = types.str;
-            default = "${config.hardware.nvidia.package.bin}/bin/nvidia-smi";
+            default = "${config.hardware.nvidia.package.driver.bin}/bin/nvidia-smi";
             defaultText = lib.literalExpression ''
-              "''${config.hardware.nvidia.package.bin}/bin/nvidia-smi"
+              "''${config.hardware.nvidia.package.driver.bin}/bin/nvidia-smi"
             '';
             description = "Path or command to be used for the nvidia-smi executable.";
           };
diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 7e613794e6f3..fb69ff215299 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -768,7 +768,7 @@ in
         with pkgs;
         [
           # unfree:
-          # config.boot.kernelPackages.nvidiaPackages.latest.bin
+          # pkgs.nvidiaPackages.latest.driver.bin
           libva-utils
           procps
           radeontop
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 2fb9f2114c36..1f430de701b3 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -92,9 +92,9 @@ in
         (as a convenience), and returns an attribute set containing at
         the very least an attribute {var}`kernel`.
         Additional attributes may be needed depending on your
-        configuration.  For instance, if you use the NVIDIA X driver,
+        configuration. For instance, if you use the NVIDIA X driver,
         then it also needs to contain an attribute
-        {var}`nvidia_x11`.
+        {var}`nvidiaPackages`.
 
         Please note that we strictly support kernel versions that are
         maintained by the Linux developers only. More information on the
@@ -193,7 +193,7 @@ in
     boot.extraModulePackages = mkOption {
       type = types.listOf types.package;
       default = [ ];
-      example = literalExpression "[ config.boot.kernelPackages.nvidia_x11 ]";
+      example = literalExpression "[ config.boot.kernelPackages.nvidiaPackages.production.open ]";
       description = "A list of additional packages supplying kernel modules.";
     };
 
diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
index a0be2983747f..30164e648cd3 100644
--- a/nixos/tests/nvidia-container-toolkit.nix
+++ b/nixos/tests/nvidia-container-toolkit.nix
@@ -109,7 +109,7 @@ in
         inherit nvidia-container-toolkit;
         nvidia = {
           open = true;
-          package = config.boot.kernelPackages.nvidiaPackages.stable.open;
+          package = config.boot.kernelPackages.nvidiaPackages.stable;
         };
         graphics.enable = lib.mkDefault true;
       };
diff --git a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
index 3163024ec595..fa3d119a9f4d 100644
--- a/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
+++ b/pkgs/applications/networking/cluster/k3s/docs/examples/NVIDIA.md
@@ -7,7 +7,7 @@
 ```
 hardware.nvidia = {
   open = true;
-  package = config.boot.kernelPackages.nvidiaPackages.stable; # change to match your kernel
+  package = pkgs.nvidiaPackages.stable; # change to the branch you want
   nvidiaSettings = true;
 };
 
diff --git a/pkgs/by-name/bu/bumblebee/package.nix b/pkgs/by-name/bu/bumblebee/package.nix
index 3c454536bdc1..593e74b98efb 100644
--- a/pkgs/by-name/bu/bumblebee/package.nix
+++ b/pkgs/by-name/bu/bumblebee/package.nix
@@ -30,8 +30,8 @@
   xorg-server,
   kmod,
   xf86-video-nouveau,
-  nvidia_x11 ? linuxPackages.nvidia_x11,
-  linuxPackages,
+  nvidia_x11 ? nvidiaPackages.stable.driver,
+  nvidiaPackages,
   pkgsi686Linux,
   virtualgl,
   libglvnd,
@@ -41,7 +41,7 @@
   # TODO: Confusing. Perhaps use "SubArch" instead of i686?
   nvidia_x11_i686 ?
     if stdenv.hostPlatform.system == "x86_64-linux" then
-      pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; }
+      pkgsi686Linux.nvidiaPackages.stable.driver.override { libsOnly = true; }
     else
       null,
   libglvnd_i686 ?
diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
index c556bccb0e9d..a3c59914b28f 100644
--- a/pkgs/by-name/gl/gl-gsync-demo/package.nix
+++ b/pkgs/by-name/gl/gl-gsync-demo/package.nix
@@ -5,12 +5,12 @@
   libglut,
   glew,
   libxext,
-  linuxPackages,
+  nvidiaPackages,
   lib,
 }:
 
 let
-  inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
+  inherit (nvidiaPackages.stable.settings) libXNVCtrl;
 in
 
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/gw/gwe/package.nix b/pkgs/by-name/gw/gwe/package.nix
index 6bbfb8d8ab6f..6e6d7929c6ad 100644
--- a/pkgs/by-name/gw/gwe/package.nix
+++ b/pkgs/by-name/gw/gwe/package.nix
@@ -14,7 +14,7 @@
   libdazzle,
   libappindicator,
   libnotify,
-  linuxPackages,
+  nvidiaPackages,
 }:
 
 let
@@ -34,7 +34,7 @@ let
       setuptools
     ]
   );
-  nvidia_x11 = linuxPackages.nvidia_x11;
+  nvidia = nvidiaPackages.stable;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gwe";
@@ -83,8 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : "${
         builtins.concatStringsSep ":" [
           (lib.makeBinPath [
-            nvidia_x11
-            nvidia_x11.settings
+            nvidia.driver
+            nvidia.settings
           ])
           "/run/wrappers/bin"
         ]
diff --git a/pkgs/by-name/li/libvibrant/package.nix b/pkgs/by-name/li/libvibrant/package.nix
index 2967df353a2b..48417ea92e7b 100644
--- a/pkgs/by-name/li/libvibrant/package.nix
+++ b/pkgs/by-name/li/libvibrant/package.nix
@@ -5,7 +5,7 @@
   cmake,
   libx11,
   libxrandr,
-  linuxPackages,
+  nvidiaPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxrandr
-    linuxPackages.nvidia_x11.settings.libXNVCtrl
+    nvidiaPackages.stable.settings.libXNVCtrl
   ];
 
   meta = {
diff --git a/pkgs/by-name/ma/mangohud/package.nix b/pkgs/by-name/ma/mangohud/package.nix
index b194204d60c5..65a0b109263b 100644
--- a/pkgs/by-name/ma/mangohud/package.nix
+++ b/pkgs/by-name/ma/mangohud/package.nix
@@ -23,14 +23,14 @@
   pkg-config,
   unzip,
   wayland,
-  linuxPackages,
+  nvidiaPackages,
   spdlog,
   libxkbcommon,
   glfw,
   libxrandr,
   x11Support ? true,
   waylandSupport ? true,
-  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform linuxPackages.nvidia_x11.settings.libXNVCtrl,
+  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform nvidiaPackages.stable.settings.libXNVCtrl,
   gamescopeSupport ? true,
   mangoappSupport ? gamescopeSupport,
   mangohudctlSupport ? gamescopeSupport,
@@ -98,7 +98,7 @@ let
     };
   };
 
-  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+  inherit (nvidiaPackages.stable.settings) libXNVCtrl;
   mangohud32 = pkgsi686Linux.mangohud;
 
 in
diff --git a/pkgs/by-name/nv/nvfancontrol/package.nix b/pkgs/by-name/nv/nvfancontrol/package.nix
index bded96ad5490..74a5801a2dca 100644
--- a/pkgs/by-name/nv/nvfancontrol/package.nix
+++ b/pkgs/by-name/nv/nvfancontrol/package.nix
@@ -2,12 +2,12 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  linuxPackages,
+  nvidiaPackages,
   libx11,
   libxext,
 }:
 let
-  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+  inherit (nvidiaPackages.stable.settings) libXNVCtrl;
 in
 rustPlatform.buildRustPackage rec {
   pname = "nvfancontrol";
diff --git a/pkgs/by-name/pr/primus-lib/package.nix b/pkgs/by-name/pr/primus-lib/package.nix
index 9294249a419b..decc1ac40586 100644
--- a/pkgs/by-name/pr/primus-lib/package.nix
+++ b/pkgs/by-name/pr/primus-lib/package.nix
@@ -5,8 +5,8 @@
   fetchpatch,
   libx11,
   libGL,
-  linuxPackages,
-  nvidia_x11 ? linuxPackages.nvidia_x11.override { libsOnly = true; },
+  nvidiaPackages,
+  nvidia_x11 ? nvidiaPackages.stable.driver.override { libsOnly = true; },
   libglvnd,
 }:
 
diff --git a/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix b/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
index 40acfecf6688..e00d3cccccca 100644
--- a/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
+++ b/pkgs/by-name/tu/tuxclocker-nvidia-plugin/package.nix
@@ -3,7 +3,7 @@
   boost,
   libx11,
   libxext,
-  linuxPackages,
+  nvidiaPackages,
   openssl,
   tuxclocker-plugins,
 }:
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
     boost
     libx11
     libxext
-    linuxPackages.nvidia_x11
-    linuxPackages.nvidia_x11.settings.libXNVCtrl
+    nvidiaPackages.stable.driver
+    nvidiaPackages.stable.settings.libXNVCtrl
     openssl
   ];
 
diff --git a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
index 68d1bee5b77a..61fac6559c91 100644
--- a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
@@ -16,8 +16,8 @@
   xfce4-panel,
   libnotify,
   lm_sensors,
-  linuxPackages,
-  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform linuxPackages.nvidia_x11.settings.libXNVCtrl,
+  nvidiaPackages,
+  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform nvidiaPackages.stable.settings.libXNVCtrl,
   gitUpdater,
 }:
 
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     lm_sensors
   ]
-  ++ lib.optionals nvidiaSupport [ linuxPackages.nvidia_x11.settings.libXNVCtrl ];
+  ++ lib.optionals nvidiaSupport [ nvidiaPackages.stable.settings.libXNVCtrl ];
 
   mesonFlags = [
     (lib.mesonEnable "xnvctrl" nvidiaSupport)
diff --git a/pkgs/by-name/xp/xpraWithNvenc/package.nix b/pkgs/by-name/xp/xpraWithNvenc/package.nix
index 169c3a657a19..6d385388ebde 100644
--- a/pkgs/by-name/xp/xpraWithNvenc/package.nix
+++ b/pkgs/by-name/xp/xpraWithNvenc/package.nix
@@ -1,8 +1,8 @@
 {
   xpra,
-  linuxPackages,
+  nvidiaPackages,
 }:
 xpra.override {
   withNvenc = true;
-  nvidia_x11 = linuxPackages.nvidia_x11.override { libsOnly = true; };
+  nvidia_x11 = nvidiaPackages.stable.driver.override { libsOnly = true; };
 }
diff --git a/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
index 169b4e28fde8..22d82ae93f42 100644
--- a/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-monitor/default.nix
@@ -19,7 +19,7 @@
   libgee,
   libgtop,
   libx11,
-  linuxPackages,
+  nvidiaPackages,
   live-chart,
   pciutils,
   udisks,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgee
     libgtop
     libx11
-    linuxPackages.nvidia_x11.settings.libXNVCtrl
+    nvidiaPackages.stable.settings.libXNVCtrl
     live-chart
     pciutils
     udisks
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 18e059342d6c..62027c24de59 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -235,7 +235,7 @@ builtins.intersectAttrs super {
 
   # CUDA needs help finding the SDK headers and libraries.
   cuda = overrideCabal (drv: {
-    extraLibraries = (drv.extraLibraries or [ ]) ++ [ pkgs.linuxPackages.nvidia_x11 ];
+    extraLibraries = (drv.extraLibraries or [ ]) ++ [ pkgs.nvidiaPackages.stable.driver ];
     configureFlags =
       (drv.configureFlags or [ ])
       ++ [
