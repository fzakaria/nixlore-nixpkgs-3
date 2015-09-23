From: "Cody Opel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-drivers: refactor & nvidia_x11 -> nvidia-drivers
Date: Wed, 23 Sep 2015 07:35:44 +0000
Message-ID: <10015.patch.3ec3ed46b728@nixpkgs.nixlore.dev>
In-Reply-To: <10015@nixpkgs.nixlore.dev>
References: <10015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10015/commits/3ec3ed46b728a2ceaac87f17fa3fd5079c3dfe8c
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ Support for version 355+
  - NVIDIA has added experimental support for EGL, bringing wayland support
    closer (does not work with wayland yet)
+ Fix i686 support (for whatever thats worth)
  - Cuda UVM is only supported on x86_64 for 346+
+ Rename nvidia_x11 -> nvidia-drivers
  - The NVIDIA driver package contains drivers for several things beyond X.Org
    so referring to it as an X11 driver is inaccurate.
  - Updated references to reflect these change
    * While updating these references it appears several packages are not
      linking against nvidia-drivers correcty, in that they use a specific
      version. Better seperation of kernelspace & userspace is required to
      solve conflicts with some packages.
+ Use the long-lived driver as the default
  - Currently the short lived driver is used which may contain breaking changes.
+ Add short-lived driver
  - Available as "nvidiaUnstable" in services.xserver.videoDrivers
+ Remove support for 173.xx
  - This driver branch requires a version of xorg-server that is no longer
    supported in nixpkgs.
+ Fix patchelf --shrink-rpath
+ Install everything explicitly to catch build failures due to changes
+ Cleanup shared object version symlinking, *.so*
+ Cuda fixes
  - Add missing cuda executables and manpages
+ GTK+3 support and used by default (GTK+3 is supported for 346+)
  - nvidia-settings now works correctly on high dpi displays
+ Add additional seperation of kernelspace and userspace to fix packaging of
  packages building against the nvidia-drivers. This is currently imcomplete,
  but the ground work for doing so is complete.
+ Add nvidia default application profiles
+ Cleanup buildinputs

cc @edolstra @vcunat
---
 nixos/modules/hardware/video/bumblebee.nix    |   2 +-
 nixos/modules/hardware/video/nvidia.nix       |  96 ++--
 nixos/modules/system/boot/kernel.nix          |   6 +-
 .../haskell-modules/configuration-common.nix  |   2 +-
 pkgs/development/r-modules/default.nix        |   4 +-
 .../linux/nvidia-drivers/builder.sh           | 522 ++++++++++++++++++
 .../linux/nvidia-drivers/default.nix          | 225 ++++++++
 .../nvidia-340.76-kernel-4.0.patch            |  28 +
 .../linux/nvidia-drivers/nvidia-4.2.patch     |  26 +
 .../linux/nvidia-drivers/sources.nix          |  36 ++
 pkgs/os-specific/linux/nvidia-x11/beta.nix    |  66 ---
 .../linux/nvidia-x11/builder-legacy173.sh     |  99 ----
 .../linux/nvidia-x11/builder-legacy304.sh     | 100 ----
 .../linux/nvidia-x11/builder-legacy340.sh     | 116 ----
 pkgs/os-specific/linux/nvidia-x11/builder.sh  | 131 -----
 pkgs/os-specific/linux/nvidia-x11/default.nix |  70 ---
 .../linux/nvidia-x11/legacy173.nix            |  44 --
 .../linux/nvidia-x11/legacy304.nix            |  53 --
 .../linux/nvidia-x11/legacy340.nix            |  66 ---
 .../nvidia-x11/nvidia-340.76-kernel-4.0.patch |  28 -
 .../linux/nvidia-x11/nvidia-4.2.patch         |  26 -
 pkgs/tools/X11/bumblebee/default.nix          |  10 +-
 pkgs/top-level/all-packages.nix               |  71 ++-
 23 files changed, 960 insertions(+), 867 deletions(-)
 create mode 100755 pkgs/os-specific/linux/nvidia-drivers/builder.sh
 create mode 100644 pkgs/os-specific/linux/nvidia-drivers/default.nix
 create mode 100644 pkgs/os-specific/linux/nvidia-drivers/nvidia-340.76-kernel-4.0.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-drivers/nvidia-4.2.patch
 create mode 100644 pkgs/os-specific/linux/nvidia-drivers/sources.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/beta.nix
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy173.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder.sh
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/default.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy173.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy304.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy340.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/nvidia-4.2.patch

diff --git a/nixos/modules/hardware/video/bumblebee.nix b/nixos/modules/hardware/video/bumblebee.nix
index e2202e1e17df..549a697ead0a 100644
--- a/nixos/modules/hardware/video/bumblebee.nix
+++ b/nixos/modules/hardware/video/bumblebee.nix
@@ -45,7 +45,7 @@ in
   config = mkIf config.hardware.bumblebee.enable {
     boot.blacklistedKernelModules = [ "nouveau" "nvidia" ];
     boot.kernelModules = [ "bbswitch" ];
-    boot.extraModulePackages = [ kernel.bbswitch kernel.nvidia_x11 ];
+    boot.extraModulePackages = [ kernel.bbswitch kernel.nvidia-drivers ];
 
     environment.systemPackages = [ bumblebee pkgs.primus ];
 
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 711576982ec3..8a30c9381758 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -1,66 +1,80 @@
-# This module provides the proprietary NVIDIA X11 / OpenGL drivers.
+# This module provides the proprietary NVIDIA drivers.
 
 { config, lib, pkgs, pkgs_i686, ... }:
 
-with lib;
-
 let
-
   drivers = config.services.xserver.videoDrivers;
-
-  # FIXME: should introduce an option like
-  # ‘hardware.video.nvidia.package’ for overriding the default NVIDIA
-  # driver.
-  nvidiaForKernel = kernelPackages:
-    if elem "nvidia" drivers then
-        kernelPackages.nvidia_x11
-    else if elem "nvidiaLegacy173" drivers then
-      kernelPackages.nvidia_x11_legacy173
-    else if elem "nvidiaLegacy304" drivers then
-      kernelPackages.nvidia_x11_legacy304
-    else if elem "nvidiaLegacy340" drivers then
-      kernelPackages.nvidia_x11_legacy340
-    else null;
-
-  nvidia_x11 = nvidiaForKernel config.boot.kernelPackages;
-  nvidia_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override { libsOnly = true; kernel = null; };
-
-  enabled = nvidia_x11 != null;
+  # FIXME: introduce an option like ‘hardware.gpu.nvidia.package’ for
+  # overriding the default NVIDIA driver.
+  nvidiaForKernel =
+    kernelPackages:
+    if lib.elem "nvidiaLegacy304" drivers then
+      kernelPackages.nvidia-drivers_legacy304
+    else if lib.elem "nvidiaLegacy340" drivers then
+      kernelPackages.nvidia-drivers_legacy340
+    else if lib.elem "nvidia" drivers then
+      kernelPackages.nvidia-drivers
+    else if lib.elem "nvidiaUnstable" drivers then
+      kernelPackages.nvidia-drivers_unstable
+    else if lib.elem "nvidiaTesting" drivers  then
+      kernelPackages.nvidia-drivers_testing
+    else
+      null;
+  nvidia-drivers = nvidiaForKernel config.boot.kernelPackages;
+  nvidia-drivers_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override {
+    buildConfig = "userspace";
+    libsOnly = true;
+    kernel = null;
+  };
+  enabled = nvidia-drivers != null;
 in
 
 {
 
-  config = mkIf enabled {
+  config = lib.mkIf enabled {
 
-    services.xserver.drivers = singleton
-      { name = "nvidia"; modules = [ nvidia_x11 ]; libPath = [ nvidia_x11 ]; };
+    services.xserver.drivers = lib.singleton {
+      name = "nvidia";
+      modules = [ nvidia-drivers ];
+      libPath = [ nvidia-drivers ];
+    };
 
-    services.xserver.screenSection =
-      ''
-        Option "RandRRotation" "on"
-      '';
+    services.xserver.screenSection = ''
+      Option "RandRRotation" "on"
+    '';
 
-    hardware.opengl.package = nvidia_x11;
-    hardware.opengl.package32 = nvidia_libs32;
+    hardware.opengl.package = nvidia-drivers;
+    hardware.opengl.package32 = nvidia-drivers_libs32;
 
-    environment.systemPackages = [ nvidia_x11 ];
+    environment.systemPackages = [ nvidia-drivers ];
 
-    boot.extraModulePackages = [ nvidia_x11 ];
+    boot.extraModulePackages = [ nvidia-drivers ];
 
     # nvidia-uvm is required by CUDA applications.
-    boot.kernelModules = [ "nvidia-uvm" ];
+    boot.kernelModules = lib.optionals nvidia-drivers.cudaUVM [
+      "nvidia-uvm"
+    ];
 
     # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
-    services.udev.extraRules =
-      ''
-        KERNEL=="nvidia_uvm", RUN+="${pkgs.stdenv.shell} -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
-      '';
+    services.udev.extraRules = lib.optionalString nvidia-drivers.cudaUVM ''
+      KERNEL=="nvidia_uvm", RUN+="${pkgs.stdenv.shell} -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \ -f 1) 0'"
+    '';
 
-    boot.blacklistedKernelModules = [ "nouveau" "nvidiafb" ];
+    boot.blacklistedKernelModules = [
+      "nouveau"
+      "nvidiafb"
+      "rivafb"
+      "rivatv"
+    ];
 
     services.acpid.enable = true;
 
-    environment.etc."OpenCL/vendors/nvidia.icd".source = "${nvidia_x11}/lib/vendors/nvidia.icd";
+    environment.etc."OpenCL/vendors/nvidia.icd".source =
+      "${nvidia-drivers}/lib/vendors/nvidia.icd"
+    ;
+    environment.etc."nvidia/nvidia-application-profiles-${nvidia-drivers.version}-rc".source = 
+      "${nvidia-drivers}/share/doc/nvidia-application-profiles-${nvidia-drivers.version}-rc"
+    ;
 
   };
 
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index ac40e8a49acf..519c937eab6c 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -33,9 +33,9 @@ in
         (as a convenience), and returns an attribute set containing at
         the very least an attribute <varname>kernel</varname>.
         Additional attributes may be needed depending on your
-        configuration.  For instance, if you use the NVIDIA X driver,
+        configuration.  For instance, if you use the NVIDIA drivers,
         then it also needs to contain an attribute
-        <varname>nvidia_x11</varname>.
+        <varname>nvidia-drivers</varname>.
       '';
     };
 
@@ -65,7 +65,7 @@ in
     boot.extraModulePackages = mkOption {
       type = types.listOf types.path;
       default = [];
-      example = literalExample "[ pkgs.linuxPackages.nvidia_x11 ]";
+      example = literalExample "[ pkgs.linuxPackages.nvidia-drivers ]";
       description = "A list of additional packages supplying kernel modules.";
     };
 
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9f7a18fa2dac..938e3c6fe421 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -80,7 +80,7 @@ self: super: {
 
   # CUDA needs help finding the SDK headers and libraries.
   cuda = overrideCabal super.cuda (drv: {
-    extraLibraries = (drv.extraLibraries or []) ++ [pkgs.linuxPackages.nvidia_x11];
+    extraLibraries = (drv.extraLibraries or []) ++ [pkgs.linuxPackages.nvidia-drivers];
     configureFlags = (drv.configureFlags or []) ++
       pkgs.lib.optional pkgs.stdenv.is64bit "--extra-lib-dirs=${pkgs.cudatoolkit}/lib64" ++ [
       "--extra-lib-dirs=${pkgs.cudatoolkit}/lib"
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 62d39d768f9f..d4a66be8f74d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -230,7 +230,7 @@ let
     cairoDevice = [ pkgs.gtk2 ];
     Cairo = [ pkgs.libtiff pkgs.libjpeg pkgs.cairo ];
     Cardinal = [ pkgs.which ];
-    CARramps = [ pkgs.linuxPackages.nvidia_x11 pkgs.liblapack ];
+    CARramps = [ pkgs.linuxPackages.nvidia-drivers pkgs.liblapack ];
     chebpol = [ pkgs.fftw ];
     ChemmineOB = [ pkgs.openbabel pkgs.pkgconfig ];
     cit = [ pkgs.gsl ];
@@ -311,7 +311,7 @@ let
     Rpoppler = [ pkgs.poppler ];
     RPostgreSQL = [ pkgs.postgresql ];
     RProtoBuf = [ pkgs.protobuf ];
-    rpud = [ pkgs.linuxPackages.nvidia_x11 ];
+    rpud = [ pkgs.linuxPackages.nvidia-drivers ];
     rPython = [ pkgs.python ];
     RSclient = [ pkgs.openssl ];
     Rserve = [ pkgs.openssl ];
diff --git a/pkgs/os-specific/linux/nvidia-drivers/builder.sh b/pkgs/os-specific/linux/nvidia-drivers/builder.sh
new file mode 100755
index 000000000000..033ebd997397
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-drivers/builder.sh
@@ -0,0 +1,522 @@
+# Generic builder for the NVIDIA drivers, supports versions 340+
+
+# Notice:
+# The generic builder does not use the exact version changes were made, so if
+# you choose to use a version not offically supported, it may require additional
+# research into at which version certain changes were made.
+
+. "${stdenv}/setup"
+
+# Fail on any error
+set -e
+
+# PatchELF RPATH shrink removes libXv from the RPATH of `nvidia-settings', as a
+# work around we run `patchelf' on everything except `nvidia-settings' (see
+# `installNvidiaBin')
+dontPatchELF=1
+
+installNvidiaBin() {
+
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Executable name
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Create the executable directory if it doesn't exist
+    if [ ! -d "${out}/bin" ] ; then
+      mkdir -p "${out}/bin"
+    fi
+
+    # Install the executable
+    cp -p "${3}" "${out}/bin"
+
+    if [ ${versionMajor} -le 340 ] && [ "${3}" == 'nvidia-settings' ] ; then
+      # For versions older than 346 add gtkPath
+      patchelf \
+        --set-interpreter "$(cat ${NIX_CC}/nix-support/dynamic-linker)" \
+        --set-rpath "${out}/lib:${glPath}:${gtkPath}:${programPath}" \
+        "${out}/bin/${3}"
+    else
+      patchelf \
+        --set-interpreter "$(cat ${NIX_CC}/nix-support/dynamic-linker)" \
+        --set-rpath "${out}/lib:${glPath}:${programPath}" \
+        "${out}/bin/${3}"
+    fi
+
+    # Shrink the RPATH for all executables except `nvidia-settings'
+    # Using --shrink-rpath removes libXv from the RPATH of `nvidia-settings'
+    if [ "${3}" != 'nvidia-settings' ] ; then
+      patchelf --shrink-rpath "${out}/bin/${3}"
+    fi
+  fi
+
+}
+
+installNvidiaHeader() {
+
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Header name (w/o extension (.h))
+  # $4 - Include sub-directory (rel to $out/include/)
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Create the include directory if it doesn't exist
+    if [ ! -d "${out}/include/${4}" ] ; then
+      mkdir -p "${out}/include/${4}"
+    fi
+
+    # Install the header
+    cp -p "${3}.h" "${out}/include/${4}"
+  fi
+
+}
+
+installNvidiaLib() {
+
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 = Library name (w/o extension (.so*))
+  # $4 = Custom so version (symlink to original) (1 is ignored since the symlink
+  #      is always created, so it can be used in place of a null value)
+  # $5 = File's so version
+  # $6 = Lib sub-directory (rel to $out/lib/)
+
+  local libFile
+  local outDir
+  local soVersion
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+
+    # Create the lib directory if it doesn't exist
+    if [ ! -d "${out}/lib/${6}" ] ; then
+      mkdir -p "${out}/lib/${6}"
+    fi
+
+    # If the source *.so.<version> isn't set use *.so.$version
+    if [ -z "${5}" ] ; then
+      soVersion=".${version}"
+    elif [ "${5}" == '-' ] ; then
+      soVersion=
+    else
+      soVersion=".${5}"
+    fi
+
+    # If $outDir is set then we need to add a trailing `/'
+    if [ -z "${6}" ] ; then
+      outDir=
+    else
+      outDir="${6}/"
+    fi
+
+    # Handle cases where the file being installed is in a subdirectory within
+    # the source directory
+    libFile="$(basename "${3}")"
+
+    # Install the library
+    cp -pd "${3}.so${soVersion}" "${out}/lib/${6}"
+
+    # Always create a symlink from the library to *.so & *.so.1
+    if [ ! -z "${soVersion}" ] ; then 
+      ln -srnf \
+        "${out}/lib/${outDir}${libFile}.so${soVersion}" \
+        "${out}/lib/${outDir}${libFile}.so"
+    fi
+    if [ "${soVersion}" != '.1' ] ; then
+      ln -srnf \
+        "${out}/lib/${outDir}${libFile}.so${soVersion}" \
+        "${out}/lib/${outDir}${libFile}.so.1"
+    fi
+
+    # If $4 wasn't 1, then create a *.so.$4 symlink
+    # Make sure that we don't set it if we haven't passed a value
+    if [ ! -z "${4}" ] ; then
+      if [ "${4}" != '-' ] && [ "${4}" != "${soVersion}" ] ; then
+        ln -srnf \
+          "${out}/lib/${outDir}${libFile}.so${soVersion}" \
+          "${out}/lib/${outDir}${libFile}.so.${4}"
+      fi
+    fi
+
+    patchelf --set-rpath \
+      "${out}/lib:${allLibPath}" \
+      "${out}/lib/${outDir}${libFile}.so${soVersion}"
+
+    patchelf --shrink-rpath "${out}/lib/${outDir}${libFile}.so${soVersion}"
+
+  fi
+
+}
+
+installNvidiaMan() {
+
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 = Man page (w/o extension (.1.gz))
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Create the manpage directory if it doesn't exist
+    if [ ! -d "${out}/share/man/man1" ] ; then
+      mkdir -p "${out}/share/man/man1"
+    fi
+
+    # Install the manpage
+    cp -p "${3}.1.gz" "${out}/share/man/man1"
+  fi
+
+}
+
+unpackFile() {
+
+  # This function prints the first 20 lines of the file, then awk's for the line
+  # with `skip=' which contains the line number where the tarball begins, then
+  # tails to that line and pipes the tarball to the required decompression
+  # utility (gzip/lzma), which interprets the tarball, and finally pipes the
+  # output to tar to extract the contents. This is exactly what the cli commands
+  # in the `.run' file do, but there is an issue with some versions so it is
+  # best to do it manually instead.
+
+  local skip
+
+  # The line you are looking for `skip=' is within the first 20 lines of the
+  # file, make sure that you aren't grepping/awking/sedding the entire 60,000+
+  # line file for 1 line (hense the use of `head').
+  skip="$(
+    head -n 20 "${src}" |
+    awk -F= '/skip=/ { print $2 ; exit ; }' |
+    grep -o '[0-9]*'
+  )"
+
+  # If the `skip=' value is null, more than likely the hash wasn't updated after
+  # bumping the version.
+  [ ! -z "${skip}" ]
+
+  if [ ${versionMajor} -le 304 ] ; then
+    tail -n +"${skip}" "${src}" | gzip -cd | tar xvf -
+  else
+    tail -n +"${skip}" "${src}" | xz -d | tar xvf -
+  fi
+
+  sourceRoot="$(pwd)"
+  export sourceRoot
+
+}
+
+buildPhase() {
+
+  local kernelBuild
+  local kernelSource
+
+  if test -n "${buildKernelspace}" ; then
+
+    # Create the kernel module
+    echo "Building the NVIDIA Linux kernel modules against: ${kernel}"
+
+    cd "${sourceRoot}/kernel"
+
+    kernelVersion="$(ls "${kernel}/lib/modules")"
+    [ ! -z "${kernelVersion}" ]
+    kernelSource="${kernel}/lib/modules/${kernelVersion}/source"
+    kernelBuild="${kernel}/lib/modules/${kernelVersion}/build"
+
+    # $src is also used by the nv makefile
+    unset src
+
+    make SYSSRC="${kernelSource}" SYSOUT="${kernelBuild}" module
+
+    # Versions 355+ combines the make files for all kernel modules. So for older
+    # versions make sure to build the Cuda UVM module
+    if [ ${versionMajor} -lt 355 ] && \
+       [ ${versionMajor} -ge 340 ] ; then
+      # 32-bit UVM support was removed in 346
+      if ([ ${versionMajor} -ge 346 ] && \
+         [ "${system}" == 'x86_64-linux' ]) || \
+         [ ${versionMajor} -lt 346 ] ; then
+        cd "${sourceRoot}/kernel/uvm"
+        make SYSSRC="${kernelSource}" SYSOUT="${kernelBuild}" module
+      fi
+    fi
+
+    cd "${sourceRoot}"
+
+  fi
+
+}
+
+nvidiaKernelspace() {
+
+  # Install the kernel modules
+  mkdir -p "${out}/lib/modules/${kernelVersion}/misc"
+
+  nuke-refs 'kernel/nvidia.ko'
+  cp -p \
+    'kernel/nvidia.ko' \
+    "${out}/lib/modules/${kernelVersion}/misc"
+
+  if [ ${versionMajor} -ge 340 ] ; then
+    if [ ${versionMajor} -ge 355 ] ; then
+      nuke-refs 'kernel/nvidia-uvm.ko'
+      cp -p \
+        'kernel/nvidia-uvm.ko' \
+        "${out}/lib/modules/${kernelVersion}/misc"
+    elif ([ ${versionMajor} -ge 346 ] && [ "${system}" == 'x86_64-linux' ]) || \
+         ([ ${versionMajor} -ge 340 ] && [ ${versionMajor} -lt 346 ]) ; then
+      nuke-refs 'kernel/uvm/nvidia-uvm.ko'
+      cp -p \
+        'kernel/uvm/nvidia-uvm.ko' \
+        "${out}/lib/modules/${kernelVersion}/misc"
+    fi
+  fi
+
+}
+
+nvidiaUserspace() {
+
+  #
+  ## Libraries
+  #
+
+    # Graphics libraries
+      # OpenGL API entry point
+      installNvidiaLib  0  0  'libGL'
+      # OpenGL ES API entry point
+      installNvidiaLib 340 0 'libGLESv1_CM'
+      installNvidiaLib 340 0 'libGLESv2' '2'
+      # EGL API entry point
+      installNvidiaLib 340 354 'libEGL' # Renamed to *.so.1 in 355+
+      installNvidiaLib 355 0 'libEGL' '-' '1'
+      installNvidiaLib 355 0 'libEGL_nvidia' '-' '0'
+
+    # Vendor neutral graphics libraries
+      installNvidiaLib 355 0 'libOpenGL' '-' '0'
+      installNvidiaLib 355 0 'libGLdispatch' '-' '0'
+
+    # Internal driver components
+      installNvidiaLib 0 173 'libGLcore'
+      installNvidiaLib 340 0 'libnvidia-eglcore'
+      installNvidiaLib 304 0 'libnvidia-glcore'
+      installNvidiaLib 340 0 'libnvidia-glsi'
+
+    # NVIDIA OpenGL-based inband frame readback
+      installNvidiaLib 340 0 'libnvidia-ifr'
+
+    # Thread local storage libraries for NVIDIA OpenGL libraries
+      installNvidiaLib 304 0 'libnvidia-tls'
+      installNvidiaLib 0 0 'tls/libnvidia-tls' '1' "${version}" 'tls'
+      ###installNvidiaLib 0 0 'tls_test_dso' '1' '-'
+
+    # X.Org DDX driver
+      if test -z "${libsOnly}" ; then
+        installNvidiaLib 0 0 'nvidia_drv' '1' '-' 'xorg/modules/drivers'
+      fi
+
+    # X.Org GLX extension module
+      if test -z "${libsOnly}" ; then
+        installNvidiaLib 0 0 'libglx' '1' "${version}" 'xorg/modules/extensions'
+      fi
+
+    # X-Video Motion Compensation library
+      installNvidiaLib 0 304 'libXvMCNVIDIA'
+
+    # VDPAU libraries
+      # https://devtalk.nvidia.com/default/topic/873035
+      # Distributed seperately in `libvdpau'
+      # https://github.com/aaronp24/libvdpau
+      # Top-level wrapper
+      ###installNvidiaLib 0 0 'libvdpau'
+      # Debug trace library
+      ###installNvidiaLib 0 0 'libvdpau_trace'
+      # NVIDIA VDPAU implementation
+      installNvidiaLib 304 0 'libvdpau_nvidia'
+
+    # Managment & Monitoring library
+      installNvidiaLib 304 0 'libnvidia-ml'
+
+    # CUDA libraries
+      installNvidiaLib 0 0 'libcuda'
+      installNvidiaLib 304 0 'libnvidia-compiler'
+      # CUDA video decoder library
+      installNvidiaLib 0 0 'libnvcuvid'
+
+    # OpenCL libraries
+      # Vendor independent ICD loader
+      installNvidiaLib 304 0 'libOpenCL' '1' '1.0.0'
+      # NVIDIA ICD
+      installNvidiaLib 304 0 'libnvidia-opencl'
+
+    # Linux kernel userspace driver config library
+      installNvidiaLib 0 0 'libnvidia-cfg'
+
+    # Wrapped software rendering library
+      if test -z "${libsOnly}" ; then
+        installNvidiaLib 0 0 'libnvidia-wfb' '1' "${version}" 'xorg/modules'
+      fi
+
+    # Framebuffer capture library
+      installNvidiaLib 340 0 'libnvidia-fbc'
+
+    # NVENC video encoding library
+      if test -z "${libsOnly}" ; then
+        installNvidiaLib 340 0 'libnvidia-encode'
+      fi
+
+    # NVIDIA GTK+ 2/3 libraries
+      # For versions older than 346 see installNvidiaBin
+      if test -n "${nvidiasettingsSupport}" && \
+         test -z "${libsOnly}" && \
+         [ ${versionMajor} -ge 346 ] ; then
+        if test -n "${gtk3Support}" ; then
+          installNvidiaLib 346 0 'libnvidia-gtk3'
+          patchelf --set-rpath \
+            "${out}/lib:${glPath}:${gtkPath}" \
+            "${out}/lib/libnvidia-gtk3.so.${version}"
+        else
+          installNvidiaLib 346 0 'libnvidia-gtk2'
+          patchelf --set-rpath \
+            "${out}/lib:${glPath}:${gtkPath}" \
+            "${out}/lib/libnvidia-gtk2.so.${version}"
+        fi
+      fi
+
+  #
+  ## Headers
+  #
+
+    if test -z "${libsOnly}" ; then
+      # Cuda headers
+        installNvidiaHeader 0 173 'cuda' 'cuda'
+        installNvidiaHeader 0 173 'cudaGL' 'cuda'
+
+      # OpenGL headers
+        installNvidiaHeader 0 0 'gl' 'GL'
+        installNvidiaHeader 0 0 'glext' 'GL'
+        installNvidiaHeader 0 0 'glx' 'GL'
+        installNvidiaHeader 0 0 'glxext' 'GL'
+    fi
+
+  #
+  ## Executables (support programs)
+  #
+
+    if test -z "${libsOnly}" ; then
+      ###installNvidiaBin 0 0 'mkprecompiled'
+      ###installNvidiaBin 0 0 'nvidia-bug-report.sh'
+      installNvidiaBin 340 0 'nvidia-cuda-mps-control'
+      installNvidiaBin 340 0 'nvidia-cuda-mps-server'
+      installNvidiaBin 304 304 'nvidia-cuda-proxy-control'
+      installNvidiaBin 304 304 'nvidia-cuda-proxy-server'
+      installNvidiaBin 304 0 'nvidia-debugdump'
+      ###installNvidiaBin 0 0 'nvidia-installer'
+      ###installNvidiaBin 340 0 'nvidia-modprobe'
+      installNvidiaBin 340 0 'nvidia-persistenced'
+      if test -n "${nvidiasettingsSupport}" ; then
+        installNvidiaBin 0 0 'nvidia-settings'
+      fi
+      # System Management Interface
+      installNvidiaBin 0 0 'nvidia-smi'
+      ###installNvidiaBin 0 0 'nvidia-xconfig'
+      ###installNvidiaBin 0 0 'tls_test' (also tls_test.so)
+    fi
+
+  #
+  ## Manpages
+  #
+
+    if test -z "${libsOnly}" ; then
+      installNvidiaMan 340 0 'nvidia-cuda-mps-control'
+      installNvidiaMan 304 304 'nvidia-cuda-proxy-control'
+      ###installNvidiaMan 0 0 'nvidia-installer'
+      ###installNvidiaMan 0 0 'nvidia-modprobe'
+      installNvidiaMan 340 0 'nvidia-persistenced'
+      if test -n "${nvidiasettingsSupport}" ; then
+        installNvidiaMan 0 0 'nvidia-settings'
+      fi
+      installNvidiaMan 0 0 'nvidia-smi'
+      ###installNvidiaMan 0 0 'nvidia-xconfig'
+    fi
+
+  #
+  ## Configs
+  #
+
+    if test -z "${libsOnly}" ; then
+      # NVIDIA application profiles
+        mkdir -p "${out}/share/doc"
+        if [ ${versionMajor} -ge 340 ] ; then
+          cp -p \
+            "nvidia-application-profiles-${version}-key-documentation" \
+            "${out}/share/doc"
+          cp -p \
+            "nvidia-application-profiles-${version}-rc" \
+            "${out}/share/doc"
+        fi
+
+      # OpenCL ICD config
+        mkdir -p "${out}/lib/vendors"
+        cp -p 'nvidia.icd' "${out}/lib/vendors"
+    fi
+
+  #
+  ## Desktop Entries
+  #
+
+    if test -z "${libsOnly}" ; then
+      if test -n "${nvidiasettingsSupport}" ; then
+        # NVIDIA Settings .desktop entry
+          mkdir -p "${out}/share/applications"
+          cp -p 'nvidia-settings.desktop' "${out}/share/applications"
+          substituteInPlace \
+            "${out}/share/applications/nvidia-settings.desktop" \
+            --replace '__UTILS_PATH__' "${out}/bin" \
+            --replace '__PIXMAP_PATH__' "${out}/share/pixmaps"
+      fi
+    fi
+
+  #
+  ## Icons
+  #
+
+    if test -z "${libsOnly}" ; then
+      if test -n "${nvidiasettingsSupport}" ; then
+        # NVIDIA Settings icon
+          mkdir -p "${out}/share/pixmaps"
+          cp -p \
+            'nvidia-settings.png' \
+            "${out}/share/pixmaps"
+      fi
+    fi
+
+  #
+  ## Tests
+  #
+
+    if test -z "${libsOnly}" && test -n "${nvidiasettingsSupport}" ; then
+      ${out}/bin/nvidia-settings --version
+    fi
+
+}
+
+installPhase() {
+
+  # Kernelspace
+  if test -n "${buildKernelspace}" ; then
+    nvidiaKernelspace
+  fi
+
+  # Userspace
+  if test -n "${buildUserspace}" ; then
+    nvidiaUserspace
+  fi
+
+}
+
+genericBuild
+
+set +e
diff --git a/pkgs/os-specific/linux/nvidia-drivers/default.nix b/pkgs/os-specific/linux/nvidia-drivers/default.nix
new file mode 100644
index 000000000000..156c68b2a81f
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-drivers/default.nix
@@ -0,0 +1,225 @@
+{ stdenv, fetchurl
+
+, buildConfig ? "all"
+, channel ? null
+
+# Kernelspace dependencies
+, kernel ? null
+, nukeReferences
+
+# Userspace dependencies
+, xlibs
+, zlib
+
+, libsOnly ? false
+
+, nvidiasettingsSupport ? true
+  , atk ? null
+  , gdk_pixbuf ? null
+  , glib ? null
+  , pango ? null
+  , gtk2Support ? false
+    , gtk2 ? null
+  , gtk3Support ? true
+    , gtk3 ? null
+    , cairo ? null
+}:
+
+# NOTICE:
+# - ONLY versions 304+ are supported on NixOS
+
+# SHORTLIVED:  355.xx,   xorg <=1.17.x, kernel <=4.2
+# LONGLIVED:   352.xx,   xorg <=1.17.x, kernel <=4.2 (stable) <- default
+# LEGACY:      340.xx,   xorg <=1.17.x, kernel <=4.2
+# LEGACY:      304.xx,   xorg <=1.17.x, kernel <=3.16
+# UNSUPPORTED: 173.14.x, xorg <=1.15.x, kernel <=3.13
+# UNSUPPORTED: 96.43.x,  xorg <=1.12.x, kernel <=3.7
+# UNSUPPORTED: 71.86.x,  xorg <=?,      kernel <=?
+
+# If your gpu requires a version that is unsupported it is recommended to use
+# the nouveau driver.
+
+let
+  inherit (stdenv)
+    system
+    isx86_64;
+  inherit (stdenv.lib)
+    any
+    makeLibraryPath
+    optionals
+    optionalString
+    versionAtLeast
+    versionOlder;
+  sources = builtins.getAttr channel (import ./sources.nix);
+  inherit (sources)
+    versionMajor
+    versionMinor
+    sha256i686
+    sha256x86_64;
+  version = "${versionMajor}.${versionMinor}";
+  buildKernelspace = any (n: n == buildConfig) [ "kernelspace" "all" ];
+  buildUserspace = any (n: n == buildConfig) [ "userspace" "all" ];
+in
+
+assert any (n: n == buildConfig) [
+  "kernelspace"
+  "userspace"
+  "all"
+];
+assert any (n: n == channel) [
+  "legacy304"
+  "legacy340"
+  "long-lived"
+  "short-lived"
+  "testing"
+];
+assert buildKernelspace -> kernel != null;
+assert nvidiasettingsSupport -> (
+  atk != null &&
+  gdk_pixbuf != null &&
+  glib != null &&
+  pango != null && 
+  (gtk3Support || gtk2Support)
+);
+assert gtk2Support -> (
+  gtk2 != null &&
+  !gtk3Support &&
+  cairo == null &&
+  gtk3 == null
+);
+assert gtk3Support  -> (
+  versionAtLeast versionMajor "346" &&
+  cairo != null &&
+  gtk3 != null &&
+  !gtk2Support &&
+  gtk2 == null
+);
+assert libsOnly -> !buildKernelspace;
+
+stdenv.mkDerivation {
+
+  name = "nvidia-drivers-${buildConfig}-${version}"
+       + "${optionalString buildKernelspace "-${kernel.version}"}";
+
+  src = fetchurl {
+    url =
+      if system == "i686-linux" then
+        "http://us.download.nvidia.com/XFree86/Linux-x86/${version}/" +
+        "NVIDIA-Linux-x86-${version}.run"
+      else if system == "x86_64-linux" then
+        "http://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/" +
+        "NVIDIA-Linux-x86_64-${version}-no-compat32.run"
+      else
+        throw "The NVIDIA drivers do not support the `${system}' platform";
+    sha256 =
+      if system == "i686-linux" then
+        sha256i686
+      else if system == "x86_64-linux" then
+        sha256x86_64
+      else
+        throw "The NVIDIA drivers do not support the `${system}' platform";
+  };
+
+  kernel =
+    if buildKernelspace then
+      kernel.dev
+    else
+      null;
+
+  disallowedReferences =
+    if buildKernelspace then
+      [ kernel.dev ]
+    else
+      [ ];
+
+  patches =
+    optionals (versionAtLeast versionMajor "346" &&
+               versionOlder versionMajor "355") [
+      ./nvidia-4.2.patch
+    ];
+
+  # Make sure anything that isn't declared within the derivation
+  # is inherited so that it is passed to the builder.
+  inherit
+    buildKernelspace
+    buildUserspace
+    libsOnly
+    gtk3Support
+    nvidiasettingsSupport
+    version
+    versionMajor;
+
+  nativeBuildInputs = [ nukeReferences ];
+
+  builder = ./builder.sh;
+
+  dontStrip = true;
+
+  glPath = makeLibraryPath [
+    xlibs.libXext
+    xlibs.libX11
+    xlibs.libXrandr
+  ];
+  programPath = makeLibraryPath [
+    xlibs.libXv
+  ];
+  allLibPath = makeLibraryPath [
+    stdenv.cc.cc
+    xlibs.libX11
+    xlibs.libXext
+    xlibs.libXrandr
+    zlib
+  ];
+  gtkPath = optionalString (!libsOnly) (
+    makeLibraryPath (
+      [
+        atk
+        pango
+        glib
+        gdk_pixbuf
+      ] ++ (
+        if gtk3Support then [
+          cairo
+          gtk3
+        ] else [
+          gtk2
+        ]
+      )
+    )
+  );
+
+  passthru = {
+    inherit
+      version
+      versionMajor;
+    nvenc =
+      if versionAtLeast versionMajor "340" then
+        true
+      else
+        false;
+    cudaUVM =
+      if ((versionAtLeast versionMajor "340" &&
+           versionOlder versionMajor "346") ||
+          (versionAtLeast versionMajor "346" &&
+           isx86_64)) then
+        true
+      else
+        false;
+  };
+
+  meta = with stdenv.lib; {
+    description = "Drivers and Linux kernel modules for NVIDIA graphics cards";
+    homepage = http://www.nvidia.com/object/unix.html;
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [
+      codyopel
+      vcunat
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    # Resolves collision w/ xorg-server "lib/xorg/modules/extensions/libglx.so"
+    priority = 4;
+  };
+}
diff --git a/pkgs/os-specific/linux/nvidia-drivers/nvidia-340.76-kernel-4.0.patch b/pkgs/os-specific/linux/nvidia-drivers/nvidia-340.76-kernel-4.0.patch
new file mode 100644
index 000000000000..5fdc1fed7272
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-drivers/nvidia-340.76-kernel-4.0.patch
@@ -0,0 +1,28 @@
+--- a/kernel/nv-pat.c	2015-07-03 08:39:35.417031728 +0200
++++ b/kernel/nv-pat.c	2015-07-03 08:42:15.631838988 +0200
+@@ -35,8 +35,13 @@
+     unsigned long cr0 = read_cr0();
+     write_cr0(((cr0 & (0xdfffffff)) | 0x40000000));
+     wbinvd();
++#if LINUX_VERSION_CODE < KERNEL_VERSION(3, 18, 0)
+     *cr4 = read_cr4();
+     if (*cr4 & 0x80) write_cr4(*cr4 & ~0x80);
++#else
++    *cr4 = __read_cr4();
++    if (*cr4 & 0x80) __write_cr4(*cr4 & ~0x80);
++#endif
+     __flush_tlb();
+ }
+
+@@ -46,7 +51,11 @@
+     wbinvd();
+     __flush_tlb();
+     write_cr0((cr0 & 0x9fffffff));
++#if LINUX_VERSION_CODE < KERNEL_VERSION(3, 18, 0)
+     if (cr4 & 0x80) write_cr4(cr4);
++#else
++    if (cr4 & 0x80) __write_cr4(cr4);
++#endif
+ }
+
+ static int nv_determine_pat_mode(void)
diff --git a/pkgs/os-specific/linux/nvidia-drivers/nvidia-4.2.patch b/pkgs/os-specific/linux/nvidia-drivers/nvidia-4.2.patch
new file mode 100644
index 000000000000..412b786179ae
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-drivers/nvidia-4.2.patch
@@ -0,0 +1,26 @@
+diff --git a/kernel/nv-frontend.c b/kernel/nv-frontend.c
+index 65bbb1b..be39c8d 100644
+--- a/kernel/nv-frontend.c
++++ b/kernel/nv-frontend.c
+@@ -15,7 +15,7 @@
+ #include "nv-frontend.h"
+ 
+ #if defined(MODULE_LICENSE)
+-MODULE_LICENSE("NVIDIA");
++MODULE_LICENSE("GPL\0NVIDIA");
+ #endif
+ #if defined(MODULE_INFO)
+ MODULE_INFO(supported, "external");
+diff --git a/kernel/nv.c b/kernel/nv.c
+index abe81ed..05945b5 100644
+--- a/kernel/nv.c
++++ b/kernel/nv.c
+@@ -31,7 +31,7 @@
+ 
+ #if defined(NV_VMWARE) || (NV_BUILD_MODULE_INSTANCES != 0)
+ #if defined(MODULE_LICENSE)
+-MODULE_LICENSE("NVIDIA");
++MODULE_LICENSE("GPL\0NVIDIA");
+ #endif
+ #if defined(MODULE_INFO)
+ MODULE_INFO(supported, "external");
diff --git a/pkgs/os-specific/linux/nvidia-drivers/sources.nix b/pkgs/os-specific/linux/nvidia-drivers/sources.nix
new file mode 100644
index 000000000000..2a13d2cb0102
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-drivers/sources.nix
@@ -0,0 +1,36 @@
+{
+
+  # http://www.nvidia.com/object/unix.html
+
+  "legacy304" = {
+    versionMajor = "304";
+    versionMinor = "128";
+    sha256i686   = "0s4h2asljdkspr68yrzkwc9qpggngqxllbj18hs3wivm6ddnkapn";
+    sha256x86_64 = "188cv7v531mzi62gxcxvvb9qx4cp5flk6hi1s7z3al1i3lfz2jzm";
+  };
+  "legacy340" = {
+    versionMajor = "340";
+    versionMinor = "93";
+    sha256i686   = "04nni59asg8n4jyb2x6ahksqqz66ncp838dmf8g5wn9c61cc30aa";
+    sha256x86_64 = "0hs8qll6acl45gmbigimj9r1jab86041cbvwmdwcf5csaykk1clg";
+  };
+  "long-lived" = {
+    versionMajor = "352";
+    versionMinor = "41";
+    sha256i686   = "1qzn6dhkrpkx015f7y9adafn7fmz7zbxbczzf9930li8pgvmmz5k";
+    sha256x86_64 = "1k9hmmn5x9snzyggx23km64kjdqjh2kva090ha6mlayyyxrclz56";
+  };
+  "short-lived" = {
+    versionMajor = "355";
+    versionMinor = "11";
+    sha256i686   = "0rihvvz6ygyr1hwb84mh0s9sm9dr80813ac39nw33fc1jn3npkll";
+    sha256x86_64 = "0hpqs2iqwqhdq2c2qsrg4phqwdbblnnglxgkmx217hazl1i6mk0g";
+  };
+  "testing" = {
+    versionMajor = "355";
+    versionMinor = "06";
+    sha256i686   = "0nbq9nki964bk20qx34h8a7zwsbvxbwidk20g4x2snghfklsh6vl";
+    sha256x86_64 = "0rp88ya8anq6sxjwisyk7nnl5i3p1khfqm9hxwghzi2nybgn6864";
+  };
+
+}
diff --git a/pkgs/os-specific/linux/nvidia-x11/beta.nix b/pkgs/os-specific/linux/nvidia-x11/beta.nix
deleted file mode 100644
index dc6af818837a..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/beta.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xlibs, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf, cairo, nukeReferences
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
-}:
-
-with stdenv.lib;
-
-assert (!libsOnly) -> kernel != null;
-
-let
-
-  versionNumber = "349.12";
-
-  # Policy: use the highest stable version as the default (on our master).
-  inherit (stdenv.lib) makeLibraryPath;
-
-in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder.sh;
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "0x9zfw66nxv98zpkdkymlyqzspksk850bhfmza7g7pba4yba085h";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "19mfkigzffxsik3h4bsjsl481q410h804fz3rdc7chs86q4bg9h3";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath      = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr zlib stdenv.cc.cc];
-
-  gtkPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf cairo ] );
-  programPath = makeLibraryPath [ xlibs.libXv ];
-
-  buildInputs = [ perl nukeReferences ];
-
-  disallowedReferences = if libsOnly then [] else [ kernel.dev ];
-
-  meta = with stdenv.lib.meta; {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for NVIDIA graphics cards";
-    license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.vcunat ];
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-legacy173.sh b/pkgs/os-specific/linux/nvidia-x11/builder-legacy173.sh
deleted file mode 100755
index 5d47df9a87a7..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder-legacy173.sh
+++ /dev/null
@@ -1,99 +0,0 @@
-source $stdenv/setup
-
-dontPatchELF=1 # must keep libXv, $out in RPATH
-
-
-unpackFile() {
-    sh $src -x
-}
-
-
-buildPhase() {
-    if test -z "$libsOnly"; then
-        echo "Building linux driver against kernel: " $kernel;
-
-        cd usr/src/nv/
-
-        shopt -s nullglob
-
-        for a in $kpatches; do
-          patch -p1 < $a
-        done
-
-        # Workaround: get it to build on kernels that have CONFIG_XEN
-        # set.  Disable the test, apply a patch to disable the Xen
-        # functionality.
-        
-        #substituteInPlace Makefile.kbuild --replace xen_sanity_check fnord
-        #patch -p1 < $xenPatch
-
-        # Create the module.
-        kernelVersion=$(cd $kernel/lib/modules && ls)
-        sysSource=$(echo $kernel/lib/modules/$kernelVersion/source)
-        sysOut=$(echo $kernel/lib/modules/$kernelVersion/build)
-        unset src # used by the nv makefile
-        make SYSSRC=$sysSource SYSOUT=$sysOut module
-        cd ../../..
-    fi
-}
-
-
-installPhase() {
-
-    # Install libGL and friends.
-    mkdir -p $out/lib
-    cp -prd usr/lib/* usr/X11R6/lib/libXv* $out/lib/
-
-    ln -snf libGLcore.so.$versionNumber $out/lib/libGLcore.so
-    ln -snf libGLcore.so.$versionNumber $out/lib/libGLcore.so.1
-    ln -snf libGL.so.$versionNumber $out/lib/libGL.so
-    ln -snf libGL.so.$versionNumber $out/lib/libGL.so.1
-    ln -snf libnvidia-cfg.so.$versionNumber $out/lib/libnvidia-cfg.so.1
-    ln -snf libnvidia-tls.so.$versionNumber $out/lib/libnvidia-tls.so.1
-    ln -snf libnvidia-tls.so.$versionNumber $out/lib/tls/libnvidia-tls.so.1
-    ln -snf libXvMCNVIDIA.so.$versionNumber $out/lib/libXvMCNVIDIA_dynamic.so.1
-    ln -snf libcuda.so.$versionNumber $out/lib/libcuda.so.1
-
-    patchelf --set-rpath $out/lib:$glPath $out/lib/libGL.so.*.*
-    patchelf --set-rpath $out/lib:$glPath $out/lib/libXvMCNVIDIA.so.*.*
-    set +e
-    # Legacy nvidia doesn't have cuda
-    patchelf --set-rpath $cudaPath $out/lib/libcuda.so.*.*
-    set -e
-    
-    if test -z "$libsOnly"; then
-        
-        # Install the kernel module.
-        mkdir -p $out/lib/modules/$kernelVersion/misc
-        cp usr/src/nv/nvidia.ko $out/lib/modules/$kernelVersion/misc
-
-        # Install the X driver.
-        mkdir -p $out/lib/xorg/modules
-        cp -prd usr/X11R6/lib/modules/* $out/lib/xorg/modules/
-
-        ln -snf libnvidia-wfb.so.$versionNumber $out/lib/xorg/modules/libnvidia-wfb.so.1
-        ln -snf libglx.so.$versionNumber $out/lib/xorg/modules/extensions/libglx.so
-
-        patchelf --set-rpath $out/lib $out/lib/xorg/modules/extensions/libglx.so.*.*
-
-        # Install the programs.
-        mkdir -p $out/bin
-
-        for i in nvidia-settings nvidia-xconfig; do
-	    cp usr/bin/$i $out/bin/$i
-	    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-	        --set-rpath $out/lib:$programPath:$glPath $out/bin/$i
-        done
-    
-        # Header files etc.
-        cp -prd usr/include usr/share $out
-
-        # Patch the `nvidia-settings.desktop' file.
-        substituteInPlace $out/share/applications/nvidia-settings.desktop \
-            --replace '__UTILS_PATH__' $out/bin \
-            --replace '__PIXMAP_PATH__' $out/share/pixmaps
-    fi
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh b/pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh
deleted file mode 100755
index 20666fdb061f..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh
+++ /dev/null
@@ -1,100 +0,0 @@
-source $stdenv/setup
-
-dontPatchELF=1 # must keep libXv, $out in RPATH
-
-
-unpackFile() {
-    sh $src -x
-}
-
-
-buildPhase() {
-    if test -z "$libsOnly"; then
-        # Create the module.
-        echo "Building linux driver against kernel: $kernel";
-        cd kernel
-        kernelVersion=$(cd $kernel/lib/modules && ls)
-        sysSrc=$(echo $kernel/lib/modules/$kernelVersion/source)
-        sysOut=$(echo $kernel/lib/modules/$kernelVersion/build)
-        unset src # used by the nv makefile
-        make SYSSRC=$sysSrc SYSOUT=$sysOut module
-        cd ..
-    fi
-}
-
-
-installPhase() {
-
-    # Install libGL and friends.
-    mkdir -p $out/lib/vendors
-
-    for f in \
-      libcuda libGL libnvcuvid libnvidia-cfg libnvidia-compiler \
-      libnvidia-glcore libnvidia-ml libnvidia-opencl \
-      libnvidia-tls libOpenCL libnvidia-tls libvdpau_nvidia
-    do
-      cp -prd $f.* $out/lib/
-      ln -snf $f.so.$versionNumber $out/lib/$f.so
-      ln -snf $f.so.$versionNumber $out/lib/$f.so.1
-    done
-
-    cp -p nvidia.icd $out/lib/vendors/
-    cp -prd tls $out/lib/
-    cp -prd libOpenCL.so.1.0.0 $out/lib/
-    ln -snf libOpenCL.so.1.0.0 $out/lib/libOpenCL.so
-    ln -snf libOpenCL.so.1.0.0 $out/lib/libOpenCL.so.1
-
-    patchelf --set-rpath $out/lib:$glPath $out/lib/libGL.so.*.*
-    patchelf --set-rpath $out/lib:$glPath $out/lib/libvdpau_nvidia.so.*.*
-    patchelf --set-rpath $cudaPath $out/lib/libcuda.so.*.*
-
-    if test -z "$libsOnly"; then
-
-        # Install the kernel module.
-        mkdir -p $out/lib/modules/$kernelVersion/misc
-        cp kernel/nvidia.ko $out/lib/modules/$kernelVersion/misc
-
-        # Install the X driver.
-        mkdir -p $out/lib/xorg/modules
-        cp -p libnvidia-wfb.* $out/lib/xorg/modules/
-        mkdir -p $out/lib/xorg/modules/drivers
-        cp -p nvidia_drv.so $out/lib/xorg/modules/drivers
-        mkdir -p $out/lib/xorg/modules/extensions
-        cp -p libglx.so.* $out/lib/xorg/modules/extensions
-
-        ln -snf libnvidia-wfb.so.$versionNumber $out/lib/xorg/modules/libnvidia-wfb.so.1
-        ln -snf libglx.so.$versionNumber $out/lib/xorg/modules/extensions/libglx.so
-
-        patchelf --set-rpath $out/lib $out/lib/xorg/modules/extensions/libglx.so.*.*
-
-        # Install the programs.
-        mkdir -p $out/bin
-
-        for i in nvidia-settings nvidia-xconfig; do
-	    cp $i $out/bin/$i
-	    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-	        --set-rpath $out/lib:$programPath:$glPath $out/bin/$i
-        done
-
-        # Header files etc.
-        mkdir -p $out/include/nvidia
-        cp -p *.h $out/include/nvidia
-
-        mkdir -p $out/share/man/man1
-        cp -p *.1.gz $out/share/man/man1
-
-        mkdir -p $out/share/applications
-        cp -p *.desktop $out/share/applications
-
-        mkdir -p $out/share/pixmaps
-        cp -p nvidia-settings.png $out/share/pixmaps
-
-        # Patch the `nvidia-settings.desktop' file.
-        substituteInPlace $out/share/applications/nvidia-settings.desktop \
-            --replace '__UTILS_PATH__' $out/bin \
-            --replace '__PIXMAP_PATH__' $out/share/pixmaps
-    fi
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh b/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
deleted file mode 100755
index d0eec0f7403b..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
+++ /dev/null
@@ -1,116 +0,0 @@
-source $stdenv/setup
-
-dontPatchELF=1 # must keep libXv, $out in RPATH
-
-
-unpackFile() {
-    skip=$(sed 's/^skip=//; t; d' $src)
-    tail -n +$skip $src | xz -d | tar xvf -
-    sourceRoot=.
-}
-
-
-buildPhase() {
-    if test -z "$libsOnly"; then
-        # Create the module.
-        echo "Building linux driver against kernel: $kernel";
-        cd kernel
-        kernelVersion=$(cd $kernel/lib/modules && ls)
-        sysSrc=$(echo $kernel/lib/modules/$kernelVersion/source)
-        sysOut=$(echo $kernel/lib/modules/$kernelVersion/build)
-        unset src # used by the nv makefile
-        make SYSSRC=$sysSrc SYSOUT=$sysOut module
-        cd uvm
-        make SYSSRC=$sysSrc SYSOUT=$sysOut module
-        cd ..
-        cd ..
-    fi
-}
-
-
-installPhase() {
-
-    if test -z "$libsOnly"; then
-        # Install the kernel module.
-        mkdir -p $out/lib/modules/$kernelVersion/misc
-        cp kernel/nvidia.ko $out/lib/modules/$kernelVersion/misc
-        cp kernel/uvm/nvidia-uvm.ko $out/lib/modules/$kernelVersion/misc
-
-        # Install the X driver.
-        mkdir -p $out/lib/xorg/modules
-        cp -p libnvidia-wfb.* $out/lib/xorg/modules/
-        mkdir -p $out/lib/xorg/modules/drivers
-        cp -p nvidia_drv.so $out/lib/xorg/modules/drivers
-        mkdir -p $out/lib/xorg/modules/extensions
-        cp -p libglx.so.* $out/lib/xorg/modules/extensions
-
-        #patchelf --set-rpath $out/lib $out/lib/xorg/modules/extensions/libglx.so.*.*
-
-        # Install the programs.
-        mkdir -p $out/bin
-
-        for i in nvidia-settings nvidia-smi; do
-            cp $i $out/bin/$i
-            patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-                --set-rpath $out/lib:$programPath:$glPath $out/bin/$i
-        done
-
-        # Header files etc.
-        mkdir -p $out/include/nvidia
-        cp -p *.h $out/include/nvidia
-
-        mkdir -p $out/share/man/man1
-        cp -p *.1.gz $out/share/man/man1
-        rm $out/share/man/man1/nvidia-xconfig.1.gz
-
-        mkdir -p $out/share/applications
-        cp -p *.desktop $out/share/applications
-
-        mkdir -p $out/share/pixmaps
-        cp -p nvidia-settings.png $out/share/pixmaps
-
-        # Patch the `nvidia-settings.desktop' file.
-        substituteInPlace $out/share/applications/nvidia-settings.desktop \
-            --replace '__UTILS_PATH__' $out/bin \
-            --replace '__PIXMAP_PATH__' $out/share/pixmaps
-
-        # Test a bit.
-        $out/bin/nvidia-settings --version
-    fi
-
-
-    # Install libGL and friends.
-    mkdir -p "$out/lib/vendors"
-    cp -p nvidia.icd $out/lib/vendors/
-
-    cp -prd *.so.* tls "$out/lib/"
-    rm "$out"/lib/lib{glx,nvidia-wfb}.so.* # handled separately
-
-    for libname in `find "$out/lib/" -name '*.so.*'`
-    do
-      # I'm lazy to differentiate needed libs per-library, as the closure is the same.
-      # Unfortunately --shrink-rpath would strip too much.
-      patchelf --set-rpath "$out/lib:$allLibPath" "$libname"
-
-      libname_short=`echo -n "$libname" | sed 's/so\..*/so/'`
-
-      # nvidia's EGL stack seems to expect libGLESv2.so.2 to be available
-      if [ $(basename "$libname_short") == "libGLESv2.so" ]; then
-          ln -srnf "$libname" "$libname_short.2"
-      fi
-
-      ln -srnf "$libname" "$libname_short"
-      ln -srnf "$libname" "$libname_short.1"
-    done
-
-    #patchelf --set-rpath $out/lib:$glPath $out/lib/libGL.so.*.*
-    #patchelf --set-rpath $out/lib:$glPath $out/lib/libvdpau_nvidia.so.*.*
-    #patchelf --set-rpath $cudaPath $out/lib/libcuda.so.*.*
-    #patchelf --set-rpath $openclPath $out/lib/libnvidia-opencl.so.*.*
-
-    # we distribute these separately in `libvdpau`
-    rm "$out"/lib/libvdpau{.*,_trace.*}
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
deleted file mode 100755
index ba65089a4f73..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ /dev/null
@@ -1,131 +0,0 @@
-source $stdenv/setup
-
-dontPatchELF=1 # must keep libXv, $out in RPATH
-
-
-unpackFile() {
-    skip=$(sed 's/^skip=//; t; d' $src)
-    tail -n +$skip $src | xz -d | tar xvf -
-    sourceRoot=.
-}
-
-
-buildPhase() {
-    if test -z "$libsOnly"; then
-        # Create the module.
-        echo "Building linux driver against kernel: $kernel";
-        cd kernel
-        kernelVersion=$(cd $kernel/lib/modules && ls)
-        sysSrc=$(echo $kernel/lib/modules/$kernelVersion/source)
-        sysOut=$(echo $kernel/lib/modules/$kernelVersion/build)
-        unset src # used by the nv makefile
-        make SYSSRC=$sysSrc SYSOUT=$sysOut module
-
-        # nvidia no longer provides uvm kernel module for 32-bit archs
-        # http://www.nvidia.com/download/driverResults.aspx/79722/en-us
-        if [[ "$system" = "x86_64-linux" ]]; then
-            cd uvm
-            make SYSSRC=$sysSrc SYSOUT=$sysOut module
-            cd ..
-        fi
-
-        cd ..
-    fi
-}
-
-
-installPhase() {
-    # Install libGL and friends.
-    mkdir -p "$out/lib/vendors"
-    cp -p nvidia.icd $out/lib/vendors/
-
-    cp -prd *.so.* tls "$out/lib/"
-    rm "$out"/lib/lib{glx,nvidia-wfb}.so.* # handled separately
-
-    if test -z "$libsOnly"; then
-        # Install the X drivers.
-        mkdir -p $out/lib/xorg/modules
-        cp -p libnvidia-wfb.* $out/lib/xorg/modules/
-        mkdir -p $out/lib/xorg/modules/drivers
-        cp -p nvidia_drv.so $out/lib/xorg/modules/drivers
-        mkdir -p $out/lib/xorg/modules/extensions
-        cp -p libglx.so.* $out/lib/xorg/modules/extensions
-
-        # Install the kernel module.
-        mkdir -p $out/lib/modules/$kernelVersion/misc
-        for i in $(find ./kernel -name '*.ko'); do
-            nuke-refs $i
-            cp $i $out/lib/modules/$kernelVersion/misc/
-        done
-    fi
-
-    # All libs except GUI-only are in $out now, so fixup them.
-    for libname in `find "$out/lib/" -name '*.so.*'`
-    do
-      # I'm lazy to differentiate needed libs per-library, as the closure is the same.
-      # Unfortunately --shrink-rpath would strip too much.
-      patchelf --set-rpath "$out/lib:$allLibPath" "$libname"
-
-      libname_short=`echo -n "$libname" | sed 's/so\..*/so/'`
-
-      # nvidia's EGL stack seems to expect libGLESv2.so.2 to be available
-      if [ $(basename "$libname_short") == "libGLESv2.so" ]; then
-          ln -srnf "$libname" "$libname_short.2"
-      fi
-
-      ln -srnf "$libname" "$libname_short"
-      ln -srnf "$libname" "$libname_short.1"
-    done
-
-    #patchelf --set-rpath $out/lib:$glPath $out/lib/libGL.so.*.*
-    #patchelf --set-rpath $out/lib:$glPath $out/lib/libvdpau_nvidia.so.*.*
-    #patchelf --set-rpath $cudaPath $out/lib/libcuda.so.*.*
-    #patchelf --set-rpath $openclPath $out/lib/libnvidia-opencl.so.*.*
-
-    if test -z "$libsOnly"; then
-        # Install headers and /share files etc.
-        mkdir -p $out/include/nvidia
-        cp -p *.h $out/include/nvidia
-
-        mkdir -p $out/share/man/man1
-        cp -p *.1.gz $out/share/man/man1
-        rm $out/share/man/man1/nvidia-xconfig.1.gz
-
-        mkdir -p $out/share/applications
-        cp -p *.desktop $out/share/applications
-
-        mkdir -p $out/share/pixmaps
-        cp -p nvidia-settings.png $out/share/pixmaps
-
-        # Patch the `nvidia-settings.desktop' file.
-        substituteInPlace $out/share/applications/nvidia-settings.desktop \
-            --replace '__UTILS_PATH__' $out/bin \
-            --replace '__PIXMAP_PATH__' $out/share/pixmaps
-
-
-        # Install the programs.
-        mkdir -p $out/bin
-
-        for i in nvidia-settings nvidia-smi; do
-            cp $i $out/bin/$i
-            patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-                --set-rpath $out/lib:$programPath:$glPath $out/bin/$i
-        done
-
-        patchelf --set-rpath $glPath:$gtkPath $out/lib/libnvidia-gtk2.so.*.*
-
-        # Test a bit.
-        $out/bin/nvidia-settings --version
-    else
-        rm $out/lib/libnvidia-gtk2.*
-    fi
-
-    # For simplicity and dependency reduction, don't support the gtk3 interface.
-    rm $out/lib/libnvidia-gtk3.*
-
-    # we distribute these separately in `libvdpau`
-    rm "$out"/lib/libvdpau{.*,_trace.*}
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
deleted file mode 100644
index 953c8c601253..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xlibs, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf, cairo, nukeReferences
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
-}:
-
-with stdenv.lib;
-
-assert (!libsOnly) -> kernel != null;
-
-let
-
-  versionNumber = "352.41";
-
-  # Policy: use the highest stable version as the default (on our master).
-  inherit (stdenv.lib) makeLibraryPath;
-
-in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder.sh;
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "1qzn6dhkrpkx015f7y9adafn7fmz7zbxbczzf9930li8pgvmmz5k";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "1k9hmmn5x9snzyggx23km64kjdqjh2kva090ha6mlayyyxrclz56";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  patches = [ ./nvidia-4.2.patch ];
-
-  inherit versionNumber libsOnly;
-  inherit (stdenv) system;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath      = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr zlib stdenv.cc.cc];
-
-  gtkPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf cairo ] );
-  programPath = makeLibraryPath [ xlibs.libXv ];
-
-  buildInputs = [ perl nukeReferences ];
-
-  disallowedReferences = if libsOnly then [] else [ kernel.dev ];
-
-  meta = with stdenv.lib.meta; {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for NVIDIA graphics cards";
-    license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.vcunat ];
-    priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy173.nix b/pkgs/os-specific/linux/nvidia-x11/legacy173.nix
deleted file mode 100644
index 432a756b6f6b..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy173.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{stdenv, fetchurl, kernel, xlibs, zlib, gtk, atk, pango, glib, gdk_pixbuf}:
-
-let
-
-  versionNumber = "173.14.39";
-
-in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}-${kernel.version}";
-
-  builder = ./builder-legacy173.sh;
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}-pkg0.run";
-        sha256 = "08xb7s7cxmj4zv4i3645kjhlhhwxiq6km9ixmsw3vv91f7rkb6d0";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-pkg0.run";
-        sha256 = "1p2ls0xj81l8v4n6dbjj3p5wlw1iyhgzyvqcv4h5fdxhhs2cb3md";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  kernel = kernel.dev;
-
-  inherit versionNumber;
-
-  dontStrip = true;
-
-  glPath = stdenv.lib.makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
-
-  cudaPath = stdenv.lib.makeLibraryPath [zlib stdenv.cc.cc];
-
-  programPath = stdenv.lib.makeLibraryPath [ gtk atk pango glib gdk_pixbuf xlibs.libXv ];
-
-  meta = {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for Legacy NVIDIA graphics cards";
-    license = stdenv.lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy304.nix b/pkgs/os-specific/linux/nvidia-x11/legacy304.nix
deleted file mode 100644
index 7f13b6795d47..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy304.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xlibs, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
-}:
-
-with stdenv.lib;
-
-let versionNumber = "304.125"; in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder-legacy304.sh;
-
-  patches = [ ./nvidia-340.76-kernel-4.0.patch ];
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "1xy4g3yc73mb932cfr25as648k12sxpyymppb8nia3lijakv7idf";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "08p6hikn7pbfg0apnsbaqyyh2s9m5r0ckqzgjvxirn5qcyll0g5a";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath = stdenv.lib.makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
-
-  cudaPath = stdenv.lib.makeLibraryPath [zlib stdenv.cc.cc];
-
-  programPath = optionalString (!libsOnly) (stdenv.lib.makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf xlibs.libXv ] );
-
-  buildInputs = [ perl ];
-
-  meta = {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for NVIDIA graphics cards";
-    license = stdenv.lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy340.nix b/pkgs/os-specific/linux/nvidia-x11/legacy340.nix
deleted file mode 100644
index a53906ed0200..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy340.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xlibs, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
-}:
-
-with stdenv.lib;
-
-assert (!libsOnly) -> kernel != null;
-
-let
-
-  versionNumber = "340.76";
-  /* This branch is needed for G8x, G9x, and GT2xx GPUs, and motherboard chipsets based on them.
-    Ongoing support for new Linux kernels and X servers, as well as fixes for critical bugs,
-    will be included in 340.* legacy releases through the end of 2019.
-  */
-  inherit (stdenv.lib) makeLibraryPath;
-in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder-legacy340.sh;
-
-  patches = [ ./nvidia-340.76-kernel-4.0.patch ];
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "1l1nn340hc8iwlzb16gcm2xvnvkw7rf84ll89bcax70094xxjacv";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "016hnsgrcm4ly0mnkcd6c1qkciy3qmbwdwy4rlwq3m6dh4ixw7jc";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath      = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xlibs.libXext xlibs.libX11 xlibs.libXrandr zlib stdenv.cc.cc];
-
-  programPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf xlibs.libXv ] );
-
-  buildInputs = [ perl ];
-
-  meta = with stdenv.lib.meta; {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for NVIDIA graphics cards";
-    license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.vcunat ];
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch b/pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch
deleted file mode 100644
index 5fdc1fed7272..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/kernel/nv-pat.c	2015-07-03 08:39:35.417031728 +0200
-+++ b/kernel/nv-pat.c	2015-07-03 08:42:15.631838988 +0200
-@@ -35,8 +35,13 @@
-     unsigned long cr0 = read_cr0();
-     write_cr0(((cr0 & (0xdfffffff)) | 0x40000000));
-     wbinvd();
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(3, 18, 0)
-     *cr4 = read_cr4();
-     if (*cr4 & 0x80) write_cr4(*cr4 & ~0x80);
-+#else
-+    *cr4 = __read_cr4();
-+    if (*cr4 & 0x80) __write_cr4(*cr4 & ~0x80);
-+#endif
-     __flush_tlb();
- }
-
-@@ -46,7 +51,11 @@
-     wbinvd();
-     __flush_tlb();
-     write_cr0((cr0 & 0x9fffffff));
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(3, 18, 0)
-     if (cr4 & 0x80) write_cr4(cr4);
-+#else
-+    if (cr4 & 0x80) __write_cr4(cr4);
-+#endif
- }
-
- static int nv_determine_pat_mode(void)
diff --git a/pkgs/os-specific/linux/nvidia-x11/nvidia-4.2.patch b/pkgs/os-specific/linux/nvidia-x11/nvidia-4.2.patch
deleted file mode 100644
index 412b786179ae..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/nvidia-4.2.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/kernel/nv-frontend.c b/kernel/nv-frontend.c
-index 65bbb1b..be39c8d 100644
---- a/kernel/nv-frontend.c
-+++ b/kernel/nv-frontend.c
-@@ -15,7 +15,7 @@
- #include "nv-frontend.h"
- 
- #if defined(MODULE_LICENSE)
--MODULE_LICENSE("NVIDIA");
-+MODULE_LICENSE("GPL\0NVIDIA");
- #endif
- #if defined(MODULE_INFO)
- MODULE_INFO(supported, "external");
-diff --git a/kernel/nv.c b/kernel/nv.c
-index abe81ed..05945b5 100644
---- a/kernel/nv.c
-+++ b/kernel/nv.c
-@@ -31,7 +31,7 @@
- 
- #if defined(NV_VMWARE) || (NV_BUILD_MODULE_INSTANCES != 0)
- #if defined(MODULE_LICENSE)
--MODULE_LICENSE("NVIDIA");
-+MODULE_LICENSE("GPL\0NVIDIA");
- #endif
- #if defined(MODULE_INFO)
- MODULE_INFO(supported, "external");
diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
index d314c7857ea6..0b8e83ccf7f7 100644
--- a/pkgs/tools/X11/bumblebee/default.nix
+++ b/pkgs/tools/X11/bumblebee/default.nix
@@ -25,11 +25,11 @@
 , libX11, glibc, glib, libbsd
 , makeWrapper, buildEnv, module_init_tools
 , xorg, xkeyboard_config
-, nvidia_x11, virtualgl
+, nvidia-drivers, virtualgl
 # The below should only be non-null in a x86_64 system. On a i686
-# system the above nvidia_x11 and virtualgl will be the i686 packages.
+# system the above nvidia-drivers and virtualgl will be the i686 packages.
 # TODO: Confusing. Perhaps use "SubArch" instead of i686?
-, nvidia_x11_i686 ? null
+, nvidia-drivers_i686 ? null
 , virtualgl_i686 ? null
 , useDisplayDevice ? false
 , extraDeviceOptions ? ""
@@ -60,7 +60,7 @@ let
   hostEnv = buildEnv {
     name = "bumblebee-x64-env";
     paths = [
-      nvidia_x11
+      nvidia-drivers
       virtualgl
     ];
   };
@@ -70,7 +70,7 @@ let
     then buildEnv {
       name = "bumblebee-i686-env";
       paths = [
-       nvidia_x11_i686
+       nvidia-drivers_i686
        virtualgl_i686
       ];
     }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aed68689f7d6..903d24fd5bd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9747,11 +9747,40 @@ let
 
     nvidiabl = callPackage ../os-specific/linux/nvidiabl { };
 
-    nvidia_x11_legacy173 = callPackage ../os-specific/linux/nvidia-x11/legacy173.nix { };
-    nvidia_x11_legacy304 = callPackage ../os-specific/linux/nvidia-x11/legacy304.nix { };
-    nvidia_x11_legacy340 = callPackage ../os-specific/linux/nvidia-x11/legacy340.nix { };
-    nvidia_x11_beta      = callPackage ../os-specific/linux/nvidia-x11/beta.nix { };
-    nvidia_x11           = callPackage ../os-specific/linux/nvidia-x11 { };
+    nvidia-drivers_legacy304 = callPackage ../os-specific/linux/nvidia-drivers {
+      buildConfig = "all";
+      channel = "legacy304";
+      gtk2Support = true;
+      gtk3Support = false;
+      cairo = null;
+      gtk3 = null;
+    };
+    nvidia-drivers_legacy340 = callPackage ../os-specific/linux/nvidia-drivers {
+      buildConfig = "all";
+      channel = "legacy340";
+      gtk2Support = true;
+      gtk3Support = false;
+      cairo = null;
+      gtk3 = null;
+    };
+    nvidia-drivers = callPackage ../os-specific/linux/nvidia-drivers {
+      buildConfig = "all";
+      channel = "long-lived";
+      gtk2Support = false;
+      gtk2 = null;
+    };
+    nvidia-drivers_unstable = callPackage ../os-specific/linux/nvidia-drivers {
+      buildConfig = "all";
+      channel = "short-lived";
+      gtk2Support = false;
+      gtk2 = null;
+    };
+    nvidia-drivers_testing = callPackage ../os-specific/linux/nvidia-drivers {
+      buildConfig = "all";
+      channel = "testing";
+      gtk2Support = false;
+      gtk2 = null;
+    };
 
     rtl8812au = callPackage ../os-specific/linux/rtl8812au { };
 
@@ -12989,21 +13018,33 @@ let
 
   primus = callPackage ../tools/X11/primus {
     primusLib = callPackage ../tools/X11/primus/lib.nix {
-      nvidia = linuxPackages.nvidia_x11;
+      nvidia = linuxPackages.nvidia-drivers;
     };
 
-    primusLib_i686 = if system == "x86_64-linux"
-      then callPackage_i686 ../tools/X11/primus/lib.nix {
-             nvidia = pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; };
-           }
-      else null;
+    primusLib_i686 =
+      if system == "x86_64-linux" then
+        callPackage_i686 ../tools/X11/primus/lib.nix {
+          nvidia = pkgsi686Linux.linuxPackages.nvidia-drivers.override {
+            buildConfig = "userspace";
+            libsOnly = true;
+            kernel = null;
+          };
+        }
+      else
+        null;
   };
 
   bumblebee = callPackage ../tools/X11/bumblebee {
-    nvidia_x11 = linuxPackages.nvidia_x11;
-    nvidia_x11_i686 = if system == "x86_64-linux"
-      then pkgsi686Linux.linuxPackages.nvidia_x11.override { libsOnly = true; }
-      else null;
+    nvidia-drivers = linuxPackages.nvidia-drivers;
+    nvidia-drivers_i686 =
+      if system == "x86_64-linux" then
+        pkgsi686Linux.linuxPackages.nvidia-drivers.override {
+          buildConfig = "userspace";
+          libsOnly = true;
+          kernel = null;
+        }
+      else
+        null;
     virtualgl = virtualgl;
     virtualgl_i686 = if system == "x86_64-linux"
       then pkgsi686Linux.virtualgl
