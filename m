From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] (DONOTMERGE) opengl module: use libraries.packages
Date: Wed, 31 May 2017 20:23:53 +0000
Message-ID: <26287.patch.445199f8337b@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287/commits/445199f8337b40166e848f2a9f11834ed4add722
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FIXME: fglrx is not patched to use new paths yet!

References to OpenGL drivers path and other paths are replaced throughout
nixpkgs tree.

User-facing changes:

* `hardware.opengl.driSupport32Bit` is gone, replaced by generic `libraries.support32Bit`;
* `hardware.opengl.driSupport` is gone (not used anywhere);
* `hardware.opengl.extraPackages{,32}` are replaced by `libraries.packages`
  which is a function;
---
 nixos/modules/hardware/opengl.nix             | 116 ++++--------------
 nixos/modules/hardware/video/amdgpu-pro.nix   |  15 ++-
 nixos/modules/hardware/video/ati.nix          |  19 +--
 nixos/modules/hardware/video/nvidia.nix       |  32 ++---
 nixos/modules/rename.nix                      |  11 +-
 nixos/modules/services/misc/cgminer.nix       |   1 -
 .../services/x11/display-managers/sddm.nix    |   8 +-
 nixos/modules/services/x11/xserver.nix        |   8 +-
 .../virtualisation/parallels-guest.nix        |  25 ++--
 pkgs/build-support/build-fhs-userenv/env.nix  |   2 +-
 pkgs/development/libraries/mesa/default.nix   |   4 +-
 pkgs/games/factorio/default.nix               |   6 +-
 pkgs/games/multimc/default.nix                |   2 +-
 pkgs/games/tome4/default.nix                  |   4 +-
 14 files changed, 97 insertions(+), 156 deletions(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 486fe7c1cd8f..918975a6dde4 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, pkgs_i686, ... }:
+{ config, lib, pkgs, pkgs_multiarch, ... }:
 
 with lib;
 
@@ -10,23 +10,9 @@ let
 
   videoDrivers = config.services.xserver.videoDrivers;
 
-  makePackage = p: pkgs.buildEnv {
-    name = "mesa-drivers+txc-${p.mesa_drivers.version}";
-    paths =
-      [ p.mesa_drivers
-        p.mesa_drivers.out # mainly for libGL
-        (if cfg.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
-      ];
-  };
-
-  package = pkgs.buildEnv {
-    name = "opengl-drivers";
-    paths = [ cfg.package ] ++ cfg.extraPackages;
-  };
-
-  package32 = pkgs.buildEnv {
-    name = "opengl-drivers-32bit";
-    paths = [ cfg.package32 ] ++ cfg.extraPackages32;
+  makePackage = paths: pkgs.buildEnv {
+    name = "mesa-drivers+txc-${pkgs.mesa_drivers.version}";
+    inherit paths;
   };
 
 in
@@ -40,27 +26,6 @@ in
       internal = true;
     };
 
-    hardware.opengl.driSupport = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to enable accelerated OpenGL rendering through the
-        Direct Rendering Interface (DRI).
-      '';
-    };
-
-    hardware.opengl.driSupport32Bit = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        On 64-bit systems, whether to support Direct Rendering for
-        32-bit applications (such as Wine).  This is currently only
-        supported for the <literal>nvidia</literal> and 
-        <literal>ati_unfree</literal> drivers, as well as
-        <literal>Mesa</literal>.
-      '';
-    };
-
     hardware.opengl.s3tcSupport = mkOption {
       type = types.bool;
       default = false;
@@ -73,41 +38,10 @@ in
     };
 
     hardware.opengl.package = mkOption {
-      type = types.package;
-      internal = true;
-      description = ''
-        The package that provides the OpenGL implementation.
-      '';
-    };
-
-    hardware.opengl.package32 = mkOption {
-      type = types.package;
+      type = types.attrsOf types.package;
       internal = true;
       description = ''
-        The package that provides the 32-bit OpenGL implementation on
-        64-bit systems. Used when <option>driSupport32Bit</option> is
-        set.
-      '';
-    };
-
-    hardware.opengl.extraPackages = mkOption {
-      type = types.listOf types.package;
-      default = [];
-      example = literalExample "with pkgs; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]";
-      description = ''
-        Additional packages to add to OpenGL drivers. This can be used
-        to add OpenCL drivers, VA-API/VDPAU drivers etc.
-      '';
-    };
-
-    hardware.opengl.extraPackages32 = mkOption {
-      type = types.listOf types.package;
-      default = [];
-      example = literalExample "with pkgs.pkgsi686Linux; [ vaapiIntel libvdpau-va-gl vaapiVdpau ]";
-      description = ''
-        Additional packages to add to 32-bit OpenGL drivers on
-        64-bit systems. Used when <option>driSupport32Bit</option> is
-        set. This can be used to add OpenCL drivers, VA-API/VDPAU drivers etc.
+        Arch-dependent package that provides the OpenGL implementation.
       '';
     };
 
@@ -115,32 +49,26 @@ in
 
   config = mkIf cfg.enable {
 
-    assertions = lib.singleton {
-      assertion = cfg.driSupport32Bit -> pkgs.stdenv.isx86_64;
-      message = "Option driSupport32Bit only makes sense on a 64-bit system.";
-    };
+    hardware.opengl.package = mkDefault (zipAttrsWith (path: makePackage) (with pkgs_multiarch; [
+      mesa_drivers
+      (mapAttrs (name: pkg: pkg.out) mesa_drivers) # mainly for libGL
+      (if cfg.s3tcSupport then libtxc_dxtn else libtxc_dxtn_s2tc)
+    ]));
+
+    boot.extraModulePackages = optional (elem "virtualbox" videoDrivers) kernelPackages.virtualboxGuestAdditions;
+
+    libraries.unsafePackages = [ cfg.package ];
 
+    # Backwards compatibility.
     system.activationScripts.setup-opengl =
       ''
-        ln -sfn ${package} /run/opengl-driver
-        ${if pkgs.stdenv.isi686 then ''
-          ln -sfn opengl-driver /run/opengl-driver-32
-        '' else if cfg.driSupport32Bit then ''
-          ln -sfn ${package32} /run/opengl-driver-32
-        '' else ''
-          rm -f /run/opengl-driver-32
-        ''}
+        if [ -L /run/opengl-driver ]; then
+          ln -sfn /run/current-system/${pkgs.stdenv.system}-lib /run/opengl-driver
+        fi
+        if [ -L /run/opengl-driver-32 ]; then
+          ln -sfn /run/current-system/${pkgs.pkgsi686Linux.stdenv.system}-lib /run/opengl-driver-32
+        fi
       '';
 
-    environment.sessionVariables.LD_LIBRARY_PATH =
-      [ "/run/opengl-driver/lib" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/lib";
-
-    environment.variables.XDG_DATA_DIRS =
-      [ "/run/opengl-driver/share" ] ++ optional cfg.driSupport32Bit "/run/opengl-driver-32/share";
-
-    hardware.opengl.package = mkDefault (makePackage pkgs);
-    hardware.opengl.package32 = mkDefault (makePackage pkgs_i686);
-
-    boot.extraModulePackages = optional (elem "virtualbox" videoDrivers) kernelPackages.virtualboxGuestAdditions;
   };
 }
diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
index 5cc96d8bd074..321281de65ed 100644
--- a/nixos/modules/hardware/video/amdgpu-pro.nix
+++ b/nixos/modules/hardware/video/amdgpu-pro.nix
@@ -1,6 +1,6 @@
 # This module provides the proprietary AMDGPU-PRO drivers.
 
-{ config, lib, pkgs, pkgs_i686, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -10,8 +10,12 @@ let
 
   enabled = elem "amdgpu-pro" drivers;
 
-  package = config.boot.kernelPackages.amdgpu-pro;
-  package32 = pkgs_i686.linuxPackages.amdgpu-pro.override { libsOnly = true; kernel = null; };
+  packageFun = pkgs_:
+    if pkgs.stdenv.system == pkgs_.stdenv.system
+    then config.boot.kernelPackages.amdgpu-pro
+    else pkgs_.linuxPackages.amdgpu-pro.override { libsOnly = true; kernel = null; };
+  package = packageFun pkgs;
+  package32 = packageFun pkgs.pkgsi686Linux;
 
   opengl = config.hardware.opengl;
 
@@ -26,8 +30,7 @@ in
     services.xserver.drivers = singleton
       { name = "amdgpu"; modules = [ package ]; libPath = [ package ]; };
 
-    hardware.opengl.package = package;
-    hardware.opengl.package32 = package32;
+    hardware.opengl.package = packageFun;
 
     boot.extraModulePackages = [ package ];
 
@@ -38,7 +41,7 @@ in
     system.activationScripts.setup-amdgpu-pro = ''
       mkdir -p /run/lib
       ln -sfn ${package}/lib ${package.libCompatDir}
-    '' + optionalString opengl.driSupport32Bit ''
+    '' + optionalString libraries.support32Bit ''
       ln -sfn ${package32}/lib ${package32.libCompatDir}
     '';
 
diff --git a/nixos/modules/hardware/video/ati.nix b/nixos/modules/hardware/video/ati.nix
index 022fdea0a0a3..98bc5cba39ce 100644
--- a/nixos/modules/hardware/video/ati.nix
+++ b/nixos/modules/hardware/video/ati.nix
@@ -1,6 +1,6 @@
 # This module provides the proprietary ATI X11 / OpenGL drivers.
 
-{ config, lib, pkgs, pkgs_i686, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -10,7 +10,11 @@ let
 
   enabled = elem "ati_unfree" drivers;
 
-  ati_x11 = config.boot.kernelPackages.ati_drivers_x11;
+  packageFun = pkgs_:
+    if pkgs.stdenv.system == pkgs_.stdenv.system
+    then config.boot.kernelPackages.ati_drivers_x11
+    else pkgs_.linuxPackages.ati_drivers_x11.override { libsOnly = true; kernel = null; };
+  package = packageFun pkgs;
 
 in
 
@@ -21,18 +25,17 @@ in
     nixpkgs.config.xorg.abiCompat = "1.17";
 
     services.xserver.drivers = singleton
-      { name = "fglrx"; modules = [ ati_x11 ]; libPath = [ "${ati_x11}/lib" ]; };
+      { name = "fglrx"; modules = [ package ]; libPath = [ "${package}/lib" ]; };
 
-    hardware.opengl.package = ati_x11;
-    hardware.opengl.package32 = pkgs_i686.linuxPackages.ati_drivers_x11.override { libsOnly = true; kernel = null; };
+    hardware.opengl.package = packageFun;
 
-    environment.systemPackages = [ ati_x11 ];
+    environment.systemPackages = [ package ];
 
-    boot.extraModulePackages = [ ati_x11 ];
+    boot.extraModulePackages = [ package ];
 
     boot.blacklistedKernelModules = [ "radeon" ];
 
-    environment.etc."ati".source = "${ati_x11}/etc/ati";
+    environment.etc."ati".source = "${package}/etc/ati";
 
   };
 
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 80abec95c03d..7ed149cab0e2 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -24,17 +24,20 @@ let
       kernelPackages.nvidia_x11_legacy340
     else null;
 
-  nvidia_x11 = nvidiaForKernel config.boot.kernelPackages;
-  nvidia_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override { libsOnly = true; kernel = null; };
-
-  nvidiaPackage = nvidia: pkgs:
-    if !nvidia.useGLVND then nvidia.out
+  packageFun = pkgs_:
+    if pkgs.stdenv.system == pkgs_.stdenv.system
+    then nvidiaForKernel config.boot.kernelPackages
+    else (nvidiaForKernel pkgs_.linuxPackages).override { libsOnly = true; kernel = null; };
+  package = packageFun pkgs;
+
+  nvidiaPackage = pkgs:
+    if !nvidia.useGLVND then (packageFun pkgs).out
     else pkgs.buildEnv {
       name = "nvidia-libs";
-      paths = [ pkgs.libglvnd nvidia.out ];
+      paths = [ pkgs.libglvnd (packageFun pkgs).out ];
     };
 
-  enabled = nvidia_x11 != null;
+  enabled = package != null;
 in
 
 {
@@ -42,24 +45,23 @@ in
   config = mkIf enabled {
 
     services.xserver.drivers = singleton
-      { name = "nvidia"; modules = [ nvidia_x11.bin ]; libPath = [ nvidia_x11 ]; };
+      { name = "nvidia"; modules = [ package.bin ]; libPath = [ package ]; };
 
     services.xserver.screenSection =
       ''
         Option "RandRRotation" "on"
       '';
 
-    environment.etc."nvidia/nvidia-application-profiles-rc" = mkIf nvidia_x11.useProfiles {
-      source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
+    environment.etc."nvidia/nvidia-application-profiles-rc" = mkIf package.useProfiles {
+      source = "${package.bin}/share/nvidia/nvidia-application-profiles-rc";
     };
 
-    hardware.opengl.package = nvidiaPackage nvidia_x11 pkgs;
-    hardware.opengl.package32 = nvidiaPackage nvidia_libs32 pkgs_i686;
+    hardware.opengl.package = nvidiaPackage;
 
-    environment.systemPackages = [ nvidia_x11.bin nvidia_x11.settings ]
-      ++ lib.filter (p: p != null) [ nvidia_x11.persistenced ];
+    environment.systemPackages = [ package.bin package.settings ]
+      ++ lib.filter (p: p != null) [ package.persistenced ];
 
-    boot.extraModulePackages = [ nvidia_x11.bin ];
+    boot.extraModulePackages = [ package.bin ];
 
     # nvidia-uvm is required by CUDA applications.
     boot.kernelModules = [ "nvidia-uvm" ];
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index c3fb5758edeb..b1c5684940ed 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -92,11 +92,12 @@ with lib;
     # !!! this hardcodes bash, could we detect from config which shell is actually used?
     (mkRenamedOptionModule [ "environment" "promptInit" ] [ "programs" "bash" "promptInit" ])
 
-    (mkRenamedOptionModule [ "services" "xserver" "driSupport" ] [ "hardware" "opengl" "driSupport" ])
-    (mkRenamedOptionModule [ "services" "xserver" "driSupport32Bit" ] [ "hardware" "opengl" "driSupport32Bit" ])
+    (mkRemovedOptionModule [ "services" "xserver" "driSupport" ] "No longer used")
+    (mkRemovedOptionModule [ "hardware" "opengl" "driSupport" ] "No longer used")
+    (mkRenamedOptionModule [ "services" "xserver" "driSupport32Bit" ] [ "libraries" "support32Bit" ])
     (mkRenamedOptionModule [ "services" "xserver" "s3tcSupport" ] [ "hardware" "opengl" "s3tcSupport" ])
     (mkRenamedOptionModule [ "hardware" "opengl" "videoDrivers" ] [ "services" "xserver" "videoDrivers" ])
-    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "hardware" "opengl" "extraPackages" ])
+    (mkRenamedOptionModule [ "services" "xserver" "vaapiDrivers" ] [ "libraries" "packages" ])
 
     (mkRenamedOptionModule [ "services" "mysql55" ] [ "services" "mysql" ])
 
@@ -214,5 +215,9 @@ with lib;
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "theme" ] [ "programs" "zsh" "ohMyZsh" "theme" ])
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "custom" ] [ "programs" "zsh" "ohMyZsh" "custom" ])
     (mkRenamedOptionModule [ "programs" "zsh" "oh-my-zsh" "plugins" ] [ "programs" "zsh" "ohMyZsh" "plugins" ])
+
+    # Libraries
+    (mkRenamedOptionModule [ "hardware" "opengl" "driSupport32Bit" ] [ "libraries" "support32Bit" ])
+    (mkRenamedOptionModule [ "hardware" "opengl" "extraPackages" ] [ "libraries" "packages" ])
   ];
 }
diff --git a/nixos/modules/services/misc/cgminer.nix b/nixos/modules/services/misc/cgminer.nix
index d5071d8ff767..14c1ef27be40 100644
--- a/nixos/modules/services/misc/cgminer.nix
+++ b/nixos/modules/services/misc/cgminer.nix
@@ -125,7 +125,6 @@ in
       wantedBy = [ "multi-user.target" ];
 
       environment = {
-        LD_LIBRARY_PATH = ''/run/opengl-driver/lib:/run/opengl-driver-32/lib'';
         DISPLAY = ":${toString config.services.xserver.display}";
         GPU_MAX_ALLOC_PERCENT = "100";
         GPU_USE_SYNC_OBJECTS = "1";
diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
index 2eb7ddcb1ec0..397ffafaa301 100644
--- a/nixos/modules/services/x11/display-managers/sddm.nix
+++ b/nixos/modules/services/x11/display-managers/sddm.nix
@@ -7,23 +7,21 @@ let
   xcfg = config.services.xserver;
   dmcfg = xcfg.displayManager;
   cfg = dmcfg.sddm;
-  xEnv = config.systemd.services."display-manager".environment;
 
   sddm = cfg.package;
 
   xserverWrapper = pkgs.writeScript "xserver-wrapper" ''
-    #!/bin/sh
-    ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
+    #!${pkgs.stdenv.shell}
     exec systemd-cat ${dmcfg.xserverBin} ${toString dmcfg.xserverArgs} "$@"
   '';
 
   Xsetup = pkgs.writeScript "Xsetup" ''
-    #!/bin/sh
+    #!${pkgs.stdenv.shell}
     ${cfg.setupScript}
   '';
 
   Xstop = pkgs.writeScript "Xstop" ''
-    #!/bin/sh
+    #!${pkgs.stdenv.shell}
     ${cfg.stopScript}
   '';
 
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 09fcdd0b72ba..3ca0ca2cb1c9 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -601,10 +601,10 @@ in
 
         environment =
           {
-            XORG_DRI_DRIVER_PATH = "/run/opengl-driver/lib/dri"; # !!! Depends on the driver selected at runtime.
-            LD_LIBRARY_PATH = concatStringsSep ":" (
-              [ "${xorg.libX11.out}/lib" "${xorg.libXext.out}/lib" "/run/opengl-driver/lib" ]
-              ++ concatLists (catAttrs "libPath" cfg.drivers));
+            XORG_DRI_DRIVER_PATH = "/run/current-system/${pkgs.stdenv.system}-lib/lib/dri"; # !!! Depends on the driver selected at runtime.
+            LD_LIBRARY_PATH =
+              [ "${xorg.libX11.out}/lib" "${xorg.libXext.out}/lib" ]
+              ++ concatLists (catAttrs "libPath" cfg.drivers);
           } // cfg.displayManager.job.environment;
 
         preStart =
diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
index bd85973ee561..265e8cabec74 100644
--- a/nixos/modules/virtualisation/parallels-guest.nix
+++ b/nixos/modules/virtualisation/parallels-guest.nix
@@ -4,7 +4,11 @@ with lib;
 
 let
 
-  prl-tools = config.boot.kernelPackages.prl-tools;
+  packageFun = pkgs_:
+    if pkgs.stdenv.system == pkgs_.stdenv.system
+    then config.boot.kernelPackages.prl-tools
+    else pkgs_.linuxPackages.prl-tools.override { libsOnly = true; kernel = null; };
+  package = packageFun pkgs;
 
 in
 
@@ -30,7 +34,7 @@ in
 
     services.xserver = {
       drivers = singleton
-        { name = "prlvideo"; modules = [ prl-tools ]; libPath = [ prl-tools ]; };
+        { name = "prlvideo"; modules = [ package ]; libPath = [ package ]; };
 
       screenSection = ''
         Option "NoMTRR"
@@ -46,14 +50,13 @@ in
       '';
     };
 
-    hardware.opengl.package = prl-tools;
-    hardware.opengl.package32 = pkgs_i686.linuxPackages.prl-tools.override { libsOnly = true; kernel = null; };
+    hardware.opengl.package = packageFun;
 
-    services.udev.packages = [ prl-tools ];
+    services.udev.packages = [ package ];
 
-    environment.systemPackages = [ prl-tools ];
+    environment.systemPackages = [ package ];
 
-    boot.extraModulePackages = [ prl-tools ];
+    boot.extraModulePackages = [ package ];
 
     boot.kernelModules = [ "prl_tg" "prl_eth" "prl_fs" "prl_fs_freeze" "acpi_memhotplug" ];
 
@@ -63,7 +66,7 @@ in
       description = "Parallels Tools' service";
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${prl-tools}/bin/prltoolsd -f";
+        ExecStart = "${package}/bin/prltoolsd -f";
         PIDFile = "/var/run/prltoolsd.pid";
       };
     };
@@ -72,9 +75,9 @@ in
       description = "Parallels Shared Folders Daemon";
       wantedBy = [ "multi-user.target" ];
       serviceConfig = rec {
-        ExecStart = "${prl-tools}/sbin/prlfsmountd ${PIDFile}";
+        ExecStart = "${package}/sbin/prlfsmountd ${PIDFile}";
         ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p /media";
-        ExecStopPost = "${prl-tools}/sbin/prlfsmountd -u";
+        ExecStopPost = "${package}/sbin/prlfsmountd -u";
         PIDFile = "/run/prlfsmountd.pid";
       };
     };
@@ -85,7 +88,7 @@ in
       bindsTo = [ "cups.service" ];
       serviceConfig = {
         Type = "forking";
-        ExecStart = "${prl-tools}/bin/prlshprint";
+        ExecStart = "${package}/bin/prlshprint";
       };
     };
 
diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 9c228b391147..3bba6a75496e 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -50,7 +50,7 @@ let
   etcProfile = writeText "profile" ''
     export PS1='${name}-chrootenv:\u@\h:\w\$ '
     export LOCALE_ARCHIVE='/usr/lib/locale/locale-archive'
-    export LD_LIBRARY_PATH='/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32'
+    export LD_LIBRARY_PATH='/run/current-system/${pkgs.stdenv.system}-lib/lib:/run/current-system/${pkgsi686Linux.stdenv.system}-lib/lib:/usr/lib:/usr/lib32'
     export PATH='/run/wrappers/bin:/usr/bin:/usr/sbin'
 
     # Force compilers and other tools to look in default search paths
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index d606fcd15483..4930a411f80f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -19,7 +19,7 @@
     and are designed to be the buildInput of other packages.
   - DRI drivers are compiled into $drivers output, which is much bigger and
     depends on LLVM. These should be searched at runtime in
-    "/run/opengl-driver{,-32}/lib/*" and so are kind-of impure (given by NixOS).
+    "/run/current-system/${system}-lib/lib/*" and so are kind-of impure (given by NixOS).
     (I suppose on non-NixOS one would create the appropriate symlinks from there.)
   - libOSMesa is in $osmesa (~4 MB)
 */
@@ -69,7 +69,7 @@ in
 let
   version = "17.1.2";
   branch  = head (splitString "." version);
-  driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";
+  driverLink = "/run/current-system/${stdenv.system}-lib";
 in
 
 stdenv.mkDerivation {
diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index 861a44fea8c5..0aa5d6acaaff 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -115,9 +115,9 @@ let
       ];
 
       installPhase = base.installPhase + ''
-        wrapProgram $out/bin/factorio                                \
-          --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
-          --run "$out/share/factorio/update-config.sh"               \
+        wrapProgram $out/bin/factorio                  \
+          --prefix LD_LIBRARY_PATH : $libPath          \
+          --run "$out/share/factorio/update-config.sh" \
           --argv0 "" \
           --add-flags "-c \$HOME/.factorio/config.cfg ${optionalString (mods != []) "--mod-directory=${modDir}"}"
 
diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index e438008b19c2..22458f32a50b 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
 
   # the install rule tries to bundle ALL deps into the output for portability
   installPhase = ''
-    RESULT=/run/opengl-driver/lib/
+    RESULT=/run/current-system/${stdenv.system}-lib/lib/
     for x in $libpath; do
       RESULT=$x/lib/:$RESULT
     done
diff --git a/pkgs/games/tome4/default.nix b/pkgs/games/tome4/default.nix
index f13190abdf70..7d5db42f246b 100644
--- a/pkgs/games/tome4/default.nix
+++ b/pkgs/games/tome4/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, openal, libpng, libvorbis, mesa_glu, premake4, SDL2, SDL2_image, SDL2_ttf }:
+{stdenv, fetchurl, openal, libpng, libvorbis, mesa_glu, mesa_noglu, premake4, SDL2, SDL2_image, SDL2_ttf }:
 
 stdenv.mkDerivation rec {
   version = "1.4.9";
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     substituteInPlace premake4.lua \
       --replace "/opt/SDL-2.0/include/SDL2" "${SDL2.dev}/include/SDL2" \
-      --replace "/usr/include/GL" "/run/opengl-driver/include"
+      --replace "/usr/include/GL" "${mesa_noglu.dev}/include"
     premake4 gmake
   '';
   makeFlags = [ "config=release" ];
