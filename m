From: "Cody Opel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia-x11: rewrite build
Date: Wed, 16 Mar 2016 02:51:15 +0000
Message-ID: <13950.patch.952babeb9ce0@nixpkgs.nixlore.dev>
In-Reply-To: <13950@nixpkgs.nixlore.dev>
References: <13950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13950/commits/952babeb9ce0394c57d2bf0668af5ccaa161a5f1
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ Support for version 361+
  - NVIDIA has added experimental support for EGL, bringing wayland
    support closer
  - Support for NVIDIA's new GLVND libraries
+ Fix i686 support (for whatever thats worth)
  - Cuda UVM is only supported on x86_64 for 346+
+ Fix kernel modules for some platforms & versions
+ Use the long-lived driver as the default
  - Previously it was unclear what the practice is for the default.
+ Add long-lived, short-lived, beta, vulkan drivers
  - Available as "nvidia/nvidiaLongLived", "nvidiaShortLived",
    "nvidiaBeta", & "nvidiaVulkan" in services.xserver.videoDrivers
+ Remove support for 173.xx
  - This driver branch requires a version of xorg-server that is no longer
    supported in nixpkgs.
+ Fix patchelf allowing --shrink-rpath to be used
+ Install everything explicitly to catch build failures due to changes
+ Cleanup shared object version symlinking, *.so*
+ Cuda fixes
  - Add missing cuda executables, libraries and manpages
+ GTK+3 support and used by default (GTK+3 is supported for 346+)
  - nvidia-settings now works correctly on high dpi displays
+ Add additional separation of kernelspace and userspace to fix packaging of
  packages building against the nvidia-drivers. This is currently imcomplete,
  but the ground work for doing so is complete.
+ Add a consistent source unpack method
+ Add nvidia default application profiles
+ Add better documentation to builder
+ Add X.Org driver config
+ Add NVIDIA ICD config
+ Cleanup buildinputs (add missing deps & remove unused)

cc @vcunat
---
 nixos/modules/hardware/video/nvidia.nix       |  88 ++-
 pkgs/os-specific/linux/nvidia-x11/beta.nix    |  66 --
 .../linux/nvidia-x11/builder-generic.sh       | 577 ++++++++++++++++++
 .../linux/nvidia-x11/builder-legacy173.sh     |  99 ---
 .../linux/nvidia-x11/builder-legacy304.sh     | 104 ----
 .../linux/nvidia-x11/builder-legacy340.sh     | 120 ----
 pkgs/os-specific/linux/nvidia-x11/builder.sh  | 136 -----
 pkgs/os-specific/linux/nvidia-x11/default.nix | 279 +++++++--
 .../linux/nvidia-x11/legacy173.nix            |  44 --
 .../linux/nvidia-x11/legacy304.nix            |  51 --
 .../linux/nvidia-x11/legacy340.nix            |  65 --
 pkgs/os-specific/linux/nvidia-x11/sources.nix |  43 ++
 pkgs/top-level/all-packages.nix               |  26 +-
 13 files changed, 927 insertions(+), 771 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/beta.nix
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy173.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
 delete mode 100755 pkgs/os-specific/linux/nvidia-x11/builder.sh
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy173.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy304.nix
 delete mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy340.nix
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/sources.nix

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 8514f765e610..b3033a3f23af 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -2,7 +2,14 @@
 
 { config, lib, pkgs, pkgs_i686, ... }:
 
-with lib;
+with {
+  inherit (lib)
+    elem
+    mkIf
+    optionals
+    optionalString
+    singleton;
+};
 
 let
 
@@ -12,20 +19,26 @@ let
   # ‘hardware.video.nvidia.package’ for overriding the default NVIDIA
   # driver.
   nvidiaForKernel = kernelPackages:
-    if elem "nvidia" drivers then
-        kernelPackages.nvidia_x11
+    if elem "nvidia" drivers || elem "nvidiaLongLived" then
+        kernelPackages.nvidia_x11_long_lived
+    else if elem "nvidiaShortLived" drivers then
+        kernelPackages.nvidia_x11_short_lived
     else if elem "nvidiaBeta" drivers then
         kernelPackages.nvidia_x11_beta
-    else if elem "nvidiaLegacy173" drivers then
-      kernelPackages.nvidia_x11_legacy173
     else if elem "nvidiaLegacy304" drivers then
       kernelPackages.nvidia_x11_legacy304
     else if elem "nvidiaLegacy340" drivers then
       kernelPackages.nvidia_x11_legacy340
+    else if elem "nvidiaVulkan" drivers then
+      kernelPackages.nvidia_x11_vulkan
     else null;
 
   nvidia_x11 = nvidiaForKernel config.boot.kernelPackages;
-  nvidia_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override { libsOnly = true; kernel = null; };
+  nvidia_x11_libs32 = (nvidiaForKernel pkgs_i686.linuxPackages).override {
+    buildConfig = "userspace";
+    libsOnly = true;
+    kernel = null;
+  };
 
   enabled = nvidia_x11 != null;
 in
@@ -34,35 +47,56 @@ in
 
   config = mkIf enabled {
 
-    services.xserver.drivers = singleton
-      { name = "nvidia"; modules = [ nvidia_x11 ]; libPath = [ nvidia_x11 ]; };
-
-    services.xserver.screenSection =
-      ''
-        Option "RandRRotation" "on"
-      '';
+    boot.blacklistedKernelModules = [
+      "nouveau"
+      "nvidiafb"
+      "rivafb"
+      "rivatv"
+    ];
 
-    hardware.opengl.package = nvidia_x11;
-    hardware.opengl.package32 = nvidia_libs32;
+    boot.extraModulePackages = [
+      nvidia_x11
+    ];
 
-    environment.systemPackages = [ nvidia_x11 ];
+    boot.kernelModules = optionals nvidia_x11.cudaUVM [
+      # nvidia-uvm is required by CUDA applications.
+      "nvidia-uvm"
+    ];
 
-    boot.extraModulePackages = [ nvidia_x11 ];
+    environment.etc."OpenCL/vendors/nvidia.icd".source =
+      "${nvidia-drivers}/etc/OpenCL/vendors/nvidia.icd";
+    environment.etc."nvidia/nvidia-application-profiles-rc.d".source =
+      "${nvidia-drivers}/etc/nvidia/nvidia-application-profiles-rc.d";
 
-    # nvidia-uvm is required by CUDA applications.
-    boot.kernelModules = [ "nvidia-uvm" ];
+    environment.systemPackages = [
+      nvidia_x11
+    ];
 
-    # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
-    services.udev.extraRules =
-      ''
-        KERNEL=="nvidia_uvm", RUN+="${pkgs.stdenv.shell} -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
-      '';
-
-    boot.blacklistedKernelModules = [ "nouveau" "nvidiafb" ];
+    hardware.opengl.package = nvidia_x11;
+    hardware.opengl.package32 = nvidia_x11_libs32;
 
     services.acpid.enable = true;
 
-    environment.etc."OpenCL/vendors/nvidia.icd".source = "${nvidia_x11}/lib/vendors/nvidia.icd";
+    # Create /dev/nvidia-uvm when the nvidia-uvm module is loaded.
+    services.udev.extraRules = optionalString nvidia_x11.cudaUVM ''
+      KERNEL=="nvidia_uvm", RUN+="${pkgs.stdenv.shell} -c 'mknod -m 666 /dev/nvidia-uvm c $(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 0'"
+    '';
+
+    services.xserver.drivers = singleton {
+      name = "nvidia";
+      modules = [
+        # x11glvnd module
+        #pkgs.libglvnd
+        nvidia_x11
+      ];
+      libPath = [
+        nvidia_x11
+      ];
+    };
+
+    services.xserver.screenSection = ''
+      Option "RandRRotation" "on"
+    '';
 
   };
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/beta.nix b/pkgs/os-specific/linux/nvidia-x11/beta.nix
deleted file mode 100644
index d53d5e19d400..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/beta.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xorg, zlib, perl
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
-  versionNumber = "361.18";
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
-        url = "http://download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "1n6nrz59r3dgcpkcpr4yw997fygkpsdbv1x45c30w781w0j1q5s5";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "12fi7vb697h38qh0f2j40q76yx9fqk6vwx20zfxhac3fvdhw2sj0";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath      = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr zlib stdenv.cc.cc];
-
-  gtkPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf cairo ] );
-  programPath = makeLibraryPath [ xorg.libXv ];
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
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh b/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
new file mode 100644
index 000000000000..f94dc8896aa4
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/builder-generic.sh
@@ -0,0 +1,577 @@
+# Generic builder for the NVIDIA drivers, supports versions 304+
+
+# Notice:
+# The generic builder does not always use the exact version changes were made,
+# so if you choose to use a version not offically supported, it may require
+# additional research into at which version certain changes were made.
+
+source "${stdenv}/setup"
+
+# Fail on any error
+set -e
+
+# PatchELF RPATH shrink removes libXv from the RPATH of `nvidia-settings',
+# as a work around we run `patchelf' on everything except `nvidia-settings'
+# (see `nvidia_patchelf`)
+dontPatchELF=1
+
+nvidia_bin_install() {
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Executable name w/ relative path
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Install the executable
+    install -D -m 755 -v "${3}" "${out}/bin/$(basename ${3})"
+  fi
+}
+
+nvidia_header_install() {
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Header name w/ relative path & w/o extension (.h)
+  # $4 - Install include sub-directory (relative to $out/include/)
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Install the header
+    install -D -m 644 -v "${3}.h" "${out}/include${4:+/${4}}/$(basename ${3}).h"
+  fi
+}
+
+nvidia_lib_install() {
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Library name w/ relative path & w/o extension (.so*)
+  # $4 - Custom shared object version (symlink *.so.<orig> -> *.so.<custom>)
+  # $5 - Source libraries' shared object version (*.so.<version>)
+  # $6 - Install library in sub-directory (relative to $out/lib/)
+
+  local libFile
+  local outDir
+  local soVersion
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # If the source *.so.<version> isn't set use *.so.$version
+    if [ -z "${5}" ] ; then
+      soVersion="${version}"
+    elif [ "${5}" == '-' ] ; then
+      unset soVersion
+    else
+      soVersion="${5}"
+    fi
+
+    # Handle cases where the file being installed is in a subdirectory within
+    # the source directory
+    libFile="$(basename "${3}")"
+
+    # Install the library
+    install -D -m 755 -v "${3}.so${soVersion:+.${soVersion}}" \
+      "${out}/lib${6:+/${6}}/${libFile}.so${soVersion:+.${soVersion}}"
+
+    # Always create a symlink from the library to *.so
+    if [ ! -z "${soVersion}" ] ; then
+      ln -fnrsv \
+        "${out}/lib${6:+/${6}}/${libFile}.so.${soVersion}" \
+        "${out}/lib${6:+/${6}}/${libFile}.so"
+    fi
+
+    # If $4 is set & does not equal $soVersion, then create a *.so.$4 symlink
+    if [ ! -z "${4}" ] && [ "${4}" != '-' ] && [ "${4}" != "${soVersion}" ] ; then
+      ln -fnrsv \
+        "${out}/lib${6:+/${6}}/${libFile}.so${soVersion:+.${soVersion}}" \
+        "${out}/lib${6:+/${6}}/${libFile}.so.${4}"
+    fi
+  fi
+}
+
+nvidia_man_install() {
+  # Usage:
+  # $1 - Min version (0 = null, for no minimum)
+  # $2 - Max version (0 = null, for no maximum)
+  # $3 - Man page (w/o extension (.1.gz))
+
+  if ([ ${1} -eq 0 ] || [ ${versionMajor} -ge ${1} ]) && \
+     ([ ${2} -eq 0 ] || [ ${versionMajor} -le ${2} ]) ; then
+    # Install the manpage
+    install -D -m 644 -v "${3}.1.gz" \
+      "${out}/share/man/man1/$(basename ${3}).1.gz"
+  fi
+}
+
+nvidia_patchelf() {
+  local executable
+  local patchLib
+
+  find "${out}/lib" -name '*.so*' -type f |
+  while read -r patchLib ; do
+    if [ -f "${patchLib}" ] ; then
+      echo "patchelf: ${patchLib} : rpath -> ${out}/lib:${allLibPath}"
+      patchelf \
+        --set-rpath "${out}/lib:${allLibPath}" \
+        "${patchLib}"
+      echo "patchelf: ${patchLib} : shrink-rpath"
+      patchelf --shrink-rpath "${patchLib}"
+    fi
+  done
+
+  for executable in $out/bin/* ; do
+    if [ -f "${executable}" ] ; then
+      echo "patchelf: ${executable} : rpath -> ${out}/lib:${allLibPath}"
+      patchelf \
+        --set-interpreter "$(cat ${NIX_CC}/nix-support/dynamic-linker)" \
+        --set-rpath "${out}/lib:${allLibPath}" \
+        "${executable}"
+      echo "patchelf: ${executable} : shrink-rpath"
+      patchelf --shrink-rpath "${executable}"
+    fi
+  done
+}
+
+unpackFile() {
+  # This function prints the first 20 lines of the file, then awk's for
+  # the line with `skip=` which contains the line number where the tarball
+  # begins, then tails to that line and pipes the tarball to the required
+  # decompression utility (gzip/xz), which interprets the tarball, and
+  # finally pipes the output to tar to extract the contents. This is
+  # exactly what the cli commands in the `.run` file do, but there is an
+  # issue with some versions so it is best to do it manually instead.
+
+  local skip
+
+  # The line you are looking for `skip=` is within the first 20 lines of
+  # the file, make sure that you aren't grepping/awking/sedding the entire
+  # 60,000+ line file for 1 line (hense the use of `head`).
+  skip="$(
+    head --lines 20 "${src}" |
+      awk -F= '/skip=/ { print $2 ; exit }' |
+      grep --only-matching '[0-9]*'
+  )"
+
+  # If the `skip=' value is null, more than likely the hash wasn't updated
+  # after bumping the version.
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
+}
+
+buildPhase() {
+  local kernelBuild
+  local kernelSource
+
+  if test -n "${buildKernelspace}" ; then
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
+    # $src is also used by the makefile
+    unset src
+
+    make \
+      SYSSRC="${kernelSource}" \
+      SYSOUT="${kernelBuild}" \
+      -j${NIX_BUILD_CORES} \
+      -l${NIX_BUILD_CORES} \
+      module
+
+    # Versions 355+ combines the make files for all kernel modules. So for
+    # older versions make sure to build the Cuda UVM module
+    if [ ${versionMajor} -lt 355 ] && \
+       [ ${versionMajor} -ge 340 ] ; then
+      # 32-bit UVM support was removed in 346
+      if ([ ${versionMajor} -ge 346 ] && \
+         [ "${system}" == 'x86_64-linux' ]) || \
+         [ ${versionMajor} -lt 346 ] ; then
+        cd "${sourceRoot}/kernel/uvm"
+        make \
+          SYSSRC="${kernelSource}" \
+          SYSOUT="${kernelBuild}" \
+          -j${NIX_BUILD_CORES} \
+          -l${NIX_BUILD_CORES} \
+          module
+      fi
+    fi
+
+    cd "${sourceRoot}"
+  fi
+}
+
+installPhase() {
+  ###############
+  # Kernelspace #
+  ###############
+  nvidia_kernelspace() {
+    #
+    ## Kernel modules
+    #
+
+    # NVIDIA kernel module
+    nuke-refs 'kernel/nvidia.ko'
+    install -D -m 644 -v 'kernel/nvidia.ko' \
+      "${out}/lib/modules/${kernelVersion}/misc/nvidia.ko"
+
+    # NVIDIA modesetting kernel module
+    if [ ${versionMajor} -ge 358 ] ; then
+      nuke-refs 'kernel/nvidia-modeset.ko'
+      install -D -m 644 -v 'kernel/nvidia-modeset.ko' \
+        "${out}/lib/modules/${kernelVersion}/misc/nvidia-modeset.ko"
+    fi
+
+    # NVIDIA cuda unified virtual memory kernel module
+    if [ ${versionMajor} -ge 340 ] ; then
+      # The uvm kernel module build directory changed in 355+
+      if [ ${versionMajor} -ge 355 ] && [ "${system}" == 'x86_64-linux' ] ; then
+        nuke-refs 'kernel/nvidia-uvm.ko'
+        install -D -m 644 -v 'kernel/nvidia-uvm.ko' \
+          "${out}/lib/modules/${kernelVersion}/misc/nvidia-uvm.ko"
+      elif ([ ${versionMajor} -ge 346 ] && [ "${system}" == 'x86_64-linux' ]) || \
+           ([ ${versionMajor} -ge 340 ] && [ ${versionMajor} -lt 346 ]) ; then
+        nuke-refs 'kernel/uvm/nvidia-uvm.ko'
+        install -D -m 644 -v 'kernel/uvm/nvidia-uvm.ko' \
+          "${out}/lib/modules/${kernelVersion}/misc/nvidia-uvm.ko"
+      fi
+    fi
+
+    #
+    ## Executables
+    #
+
+    nvidia_bin_install 340 0 'nvidia-cuda-mps-control'
+    nvidia_bin_install 340 0 'nvidia-cuda-mps-server'
+    nvidia_bin_install 304 304 'nvidia-cuda-proxy-control'
+    nvidia_bin_install 304 304 'nvidia-cuda-proxy-server'
+    ###nvidia_bin_install 340 0 'nvidia-modprobe'
+    nvidia_bin_install 340 0 'nvidia-persistenced'
+    # System Management Interface
+    nvidia_bin_install 0 0 'nvidia-smi'
+
+    #
+    ## Manpages
+    #
+
+    nvidia_man_install 340 0 'nvidia-cuda-mps-control'
+    nvidia_man_install 304 304 'nvidia-cuda-proxy-control'
+    ###nvidia_man_install 0 0 'nvidia-modprobe'
+    nvidia_man_install 340 0 'nvidia-persistenced'
+    nvidia_man_install 0 0 'nvidia-smi'
+  }
+  if test -n "${buildKernelspace}" ; then
+    nvidia_kernelspace
+  fi
+
+  #############
+  # Userspace #
+  #############
+  nvidia_userspace() {
+    #
+    ## Libraries
+    #
+
+    ## Graphics libraries
+    # OpenGL GLX API entry point (NVIDIA)
+    # - Triton only supports the NVIDIA vendor libGL implementation for
+    #   versions that do not support GLVND (<361).
+    nvidia_lib_install 0 360 'libGL' '1'
+    # OpenGL GLX API entry point (GLVND)
+    nvidia_lib_install 361 0 'libGL' '1' '1.0.0'
+    # OpenGL ES API entry point
+    nvidia_lib_install 340 360 'libGLESv1_CM' '1' # Renamed to *.so.1 in 361+
+    nvidia_lib_install 361 0 'libGLESv1_CM' '-' '1'
+    nvidia_lib_install 340 360 'libGLESv2' '2' # Renamed to *.so.2 in 361+
+    nvidia_lib_install 361 0 'libGLESv2' '-' '2'
+    # EGL API entry point
+    nvidia_lib_install 340 354 'libEGL' # Renamed to *.so.1 in 355+
+    nvidia_lib_install 355 0 'libEGL' '-' '1'
+
+    ## Vendor neutral graphics libraries
+    nvidia_lib_install 355 0 'libOpenGL' '-' '0'
+    nvidia_lib_install 361 0 'libGLX' '-' '0'
+    nvidia_lib_install 355 0 'libGLdispatch' '-' '0'
+
+    ## Vendor implementation graphics libraries
+    nvidia_lib_install 361 0 'libGLX_nvidia' '0'
+    nvidia_lib_install 361 0 'libEGL_nvidia' '0'
+    nvidia_lib_install 361 0 'libGLESv1_CM_nvidia' '1'
+    nvidia_lib_install 361 0 'libGLESv2_nvidia' '2'
+    nvidia_lib_install 304 0 'libvdpau_nvidia'
+
+    # GLX indirect support
+    # CVE-2014-8298: http://goo.gl/QTEVwu
+    #ln -fsv \
+    #  "${out}/lib/libGLX_nvidia.${version}" \
+    #  "${out}/lib/libGLX_indirect.so.0"
+
+    ## Internal driver components
+    nvidia_lib_install 340 0 'libnvidia-eglcore'
+    nvidia_lib_install 304 0 'libnvidia-glcore'
+    nvidia_lib_install 340 0 'libnvidia-glsi'
+
+    # NVIDIA OpenGL-based inband frame readback
+    nvidia_lib_install 340 0 'libnvidia-ifr'
+
+    ## Thread local storage libraries for NVIDIA OpenGL libraries
+    nvidia_lib_install 304 0 'libnvidia-tls'
+    nvidia_lib_install 0 0 'tls/libnvidia-tls' '-' "${version}" 'tls'
+    ###nvidia_lib_install 0 0 'tls_test_dso' '-' '-'
+
+    # X.Org DDX driver
+    if test -z "${libsOnly}" ; then
+      nvidia_lib_install 0 0 'nvidia_drv' '-' '-' 'xorg/modules/drivers'
+    fi
+
+    # X.Org GLX extension module
+    if test -z "${libsOnly}" ; then
+      nvidia_lib_install 0 0 'libglx' '-' "${version}" 'xorg/modules/extensions'
+    fi
+
+    # X-Video Motion Compensation library
+    nvidia_lib_install 0 304 'libXvMCNVIDIA' '1'
+
+    # Managment & Monitoring library
+    nvidia_lib_install 304 0 'libnvidia-ml' '1'
+
+    ## CUDA libraries
+    nvidia_lib_install 0 0 'libcuda'
+    nvidia_lib_install 304 0 'libnvidia-compiler'
+    # CUDA video decoder library
+    nvidia_lib_install 0 0 'libnvcuvid' '1'
+    # Fat (multiarchitecture) binary loader
+    nvidia_lib_install 361 0 'libnvidia-fatbinaryloader'
+    # Parallel Thread Execution JIT Compiler for CUDA
+    nvidia_lib_install 361 0 'libnvidia-ptxjitcompiler'
+
+    ## OpenCL libraries
+    # Vendor independent ICD loader
+    nvidia_lib_install 304 0 'libOpenCL' '1' '1.0.0'
+    # NVIDIA ICD
+    nvidia_lib_install 304 0 'libnvidia-opencl'
+
+    # Linux kernel userspace driver config library
+    nvidia_lib_install 0 0 'libnvidia-cfg'
+
+    # Wrapped software rendering library
+    if test -z "${libsOnly}" ; then
+      nvidia_lib_install 0 0 'libnvidia-wfb' '-' "${version}" 'xorg/modules'
+      # symlink libwfb -> libnvidia-wfb
+      ln -fsv \
+        "${out}/lib/xorg/modules/libnvidia-wfb.so.${version}" \
+        "${out}/lib/xorg/modules/libwfb.so"
+    fi
+
+    # Framebuffer capture library
+    nvidia_lib_install 340 0 'libnvidia-fbc'
+
+    # NVENC video encoding library
+    nvidia_lib_install 340 0 'libnvidia-encode'
+
+    # NVIDIA GTK+ 3 library
+    # For versions older than 346 see nvidia_bin_install
+    if test -n "${nvidiasettingsSupport}" && \
+       test -z "${libsOnly}" && \
+       [ ${versionMajor} -ge 346 ] ; then
+      nvidia_lib_install 346 0 'libnvidia-gtk3'
+    fi
+
+    #
+    ## Headers
+    #
+
+    if test -z "${libsOnly}" ; then
+      ## OpenGL headers
+      nvidia_header_install 0 0 'gl' 'GL'
+      nvidia_header_install 0 0 'glext' 'GL'
+      nvidia_header_install 0 0 'glx' 'GL'
+      nvidia_header_install 0 0 'glxext' 'GL'
+    fi
+
+    #
+    ## Executables
+    #
+
+    if test -z "${libsOnly}" ; then
+      ###nvidia_bin_install 0 0 'mkprecompiled'
+      ###nvidia_bin_install 0 0 'nvidia-bug-report.sh'
+      nvidia_bin_install 304 0 'nvidia-debugdump'
+      ###nvidia_bin_install 0 0 'nvidia-installer'
+      if test -n "${nvidiasettingsSupport}" ; then
+        nvidia_bin_install 0 0 'nvidia-settings'
+      fi
+      ###nvidia_bin_install 0 0 'nvidia-xconfig'
+      ###nvidia_bin_install 0 0 'tls_test' (also tls_test.so)
+    fi
+
+    #
+    ## Manpages
+    #
+
+    if test -z "${libsOnly}" ; then
+      ###nvidia_man_install 361 0 'nvidia-gridd'
+      ###nvidia_man_install 0 0 'nvidia-installer'
+      if test -n "${nvidiasettingsSupport}" ; then
+        nvidia_man_install 0 0 'nvidia-settings'
+      fi
+      ###nvidia_man_install 0 0 'nvidia-xconfig'
+    fi
+
+    #
+    ## Configs
+    #
+
+    if test -z "${libsOnly}" ; then
+      # NVIDIA application profiles
+      if [ ${versionMajor} -ge 340 ] ; then
+        install -D -m 644 -v "nvidia-application-profiles-${version}-key-documentation" \
+          "${out}/share/doc/nvidia-application-profiles-${version}-key-documentation"
+        install -D -m 644 -v "nvidia-application-profiles-${version}-rc" \
+          "${out}/share/doc/nvidia-application-profiles-${version}-rc"
+        mkdir -pv "${out}/etc/nvidia"
+        ln -fsv \
+          "${out}/share/doc/nvidia-application-profiles-${version}-rc" \
+          "${out}/etc/nvidia/nvidia-application-profiles-rc.d"
+      fi
+
+      # OpenCL ICD config
+      install -D -m 644 -v 'nvidia.icd' "${out}/etc/OpenCL/vendors/nvidia.icd"
+
+      # X.Org driver configuration file
+      if [ ${versionMajor} -ge 346 ] ; then
+        install -D -m 644 -v 'nvidia-drm-outputclass.conf' \
+          "$out/share/X11/xorg.conf.d/nvidia-drm-outputclass.conf"
+      fi
+    fi
+
+    #
+    ## Desktop Entries
+    #
+
+    if test -z "${libsOnly}" ; then
+      if test -n "${nvidiasettingsSupport}" ; then
+        # NVIDIA Settings .desktop entry
+        install -D -m 644 -v 'nvidia-settings.desktop' \
+          "${out}/share/applications/nvidia-settings.desktop"
+        sed -i "${out}/share/applications/nvidia-settings.desktop" \
+          -e "s,__UTILS_PATH__,${out}/bin," \
+          -e "s,__PIXMAP_PATH__,${out}/share/pixmaps,"
+      fi
+    fi
+
+    #
+    ## Icons
+    #
+
+    if test -z "${libsOnly}" ; then
+      if test -n "${nvidiasettingsSupport}" ; then
+        # NVIDIA Settings icon
+        install -D -m 644 -v 'nvidia-settings.png' \
+          "${out}/share/pixmaps/nvidia-settings.png"
+      fi
+    fi
+  }
+  if test -n "${buildUserspace}" ; then
+    nvidia_userspace
+  fi
+}
+
+preFixup() {
+  # Patch RPATH's in libraries and executables
+  nvidia_patchelf
+
+  # nvidia-settings special case
+  if test -z "${libsOnly}" && test -n "${nvidiasettingsSupport}" ; then
+    # Handle GTK+ path for nvidia-settings separately
+    if [ ${versionMajor} -ge 346 ] ; then
+      # NVIDIA GTK+3 library
+      local gtkLib="${out}/lib/libnvidia-gtk3.so.${version}"
+      if [ -f "${gtkLib}" ] ; then
+        echo "patchelf: ${gtkLib} : rpath -> ${out}/lib:${allLibPath}:${gtkPath}"
+        patchelf \
+          --set-rpath "${out}/lib:${allLibPath}:${gtkPath}" \
+          "${gtkLib}"
+        echo "patchelf: ${gtkLib} : shrink-rpath"
+        patchelf --shrink-rpath "${gtkLib}"
+      fi
+    else
+      local nvSetBin="${out}/bin/nvidia-settings"
+      if [ -f "${nvSetBin}" ] ; then
+        echo "patchelf: ${nvSetBin} : rpath -> ${out}/lib:${allLibPath}:${gtkPath}"
+        patchelf \
+          --set-rpath "${out}/lib:${allLibPath}:${gtkPath}" \
+          "${nvSetBin}"
+        echo "patchelf: ${nvSetBin} : shrink-rpath"
+        patchelf --shrink-rpath "${nvSetBin}"
+      fi
+    fi
+
+    # nvidia-settings loads libXv at runtime, so shrink rpath
+    # strips it out; re-add libXv here.
+    if [ -f "$out/bin/nvidia-settings" ] && \
+       test -n "${nvidiasettingsSupport}" ; then
+      local storeNvSettingsRpath
+      storeNvSettingsRpath="$(patchelf --print-rpath $out/bin/nvidia-settings)"
+      storeNvSettingsRpath="${storeNvSettingsRpath}:${libXvPath}"
+      echo "patchelf: ${out}/bin/nvidia-settings : rpath -> ${storeNvSettingsRpath}"
+      patchelf \
+        --set-rpath "${storeNvSettingsRpath}" \
+        "${out}/bin/nvidia-settings"
+    fi
+  fi
+}
+
+# Run some tests
+postFixup() {
+  # This only guarantees that libc rpath's were patched successfully
+  if test -z "${libsOnly}" && test -n "${nvidiasettingsSupport}" ; then
+    ${out}/bin/nvidia-settings --version
+  fi
+
+  # Fail if libraries contain broken RPATH's
+  local TestLib
+  find "${out}/lib" -name '*.so*' -type f |
+  while read -r TestLib ; do
+    echo "Testing rpath for: ${TestLib}"
+    if [ -n "$(ldd "${TestLib}" 2> /dev/null |
+               grep --only-matching 'not found')" ] ; then
+      echo "ERROR: failed to patch RPATH's for:"
+      echo "${TestLib}"
+      ldd ${TestLib}
+      return 1
+    fi
+    echo "PASSED"
+  done
+
+  # Fail if executables contain broken RPATH's
+  local executable
+  for executable in ${out}/bin/* ; do
+    echo "Testing rpath for: ${executable}"
+    if [ -n "$(ldd "${executable}" 2> /dev/null |
+               grep --only-matching 'not found')" ] ; then
+      echo "ERROR: failed to patch RPATH's for:"
+      echo "${executable}"
+      ldd ${out}/bin/${executable}
+      return 1
+    fi
+    echo "PASSED"
+  done
+}
+
+genericBuild
+
+set +e
\ No newline at end of file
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
index fe8267831410..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder-legacy304.sh
+++ /dev/null
@@ -1,104 +0,0 @@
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
-
-        # Move VDPAU libraries to their place
-        mkdir "$out"/lib/vdpau
-        mv "$out"/lib/libvdpau* "$out"/lib/vdpau
-    fi
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh b/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
deleted file mode 100755
index 899f12daf6b5..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder-legacy340.sh
+++ /dev/null
@@ -1,120 +0,0 @@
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
-    # We distribute these separately in `libvdpau`
-    rm "$out"/lib/libvdpau{.*,_trace.*}
-
-    # Move VDPAU libraries to their place
-    mkdir "$out"/lib/vdpau
-    mv "$out"/lib/libvdpau* "$out"/lib/vdpau
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
deleted file mode 100755
index 09c104f09e73..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ /dev/null
@@ -1,136 +0,0 @@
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
-        make SYSSRC=$sysSrc SYSOUT=$sysOut module "-j${NIX_BUILD_CORES}" "-l${NIX_BUILD_CORES}"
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
-    # According to nvidia, we're supposed to use GLVND.
-    # But so far I've failed to make any applications run using that stack.
-    #
-    # If you want to try it, swap the two lines below.
-
-    #rm "$out"/lib/libGL.so.${versionNumber} # Non-GLVND
-    rm $out/lib/libGL.so.1.* # GLVND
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
-      if [ $(basename "$libname_short") == "libGLESv2.so" -a "$libname" != "$libname_short.2" ]; then
-          ln -srnf "$libname" "$libname_short.2"
-      fi
-
-      if [[ "$libname" != "$libname_short" ]]; then
-        ln -srnf "$libname" "$libname_short"
-      fi
-      if [[ "$libname" != "$libname_short.1" ]]; then
-        ln -srnf "$libname" "$libname_short.1"
-      fi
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
-    # Move VDPAU libraries to their place
-    mkdir "$out"/lib/vdpau
-    mv "$out"/lib/libvdpau* "$out"/lib/vdpau
-}
-
-
-genericBuild
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 86abeeaa8242..71b20ea70d21 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -1,68 +1,241 @@
-{ stdenv, fetchurl, kernel ? null, xorg, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf, cairo, nukeReferences
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
+{ stdenv
+, fetchurl
+, makeWrapper
+, nukeReferences
+
+, buildConfig ? "all"
+, channel ? null
+
+# Kernelspace dependencies
+, kernel ? null
+
+# Userspace dependencies
+, xorg
+, zlib
+
+# Just needed for the passthru driver path
+, mesa_noglu
+
+, libsOnly ? false
+
+, nvidiasettingsSupport ? true
+  , atk
+  , gdk_pixbuf
+  , glib
+  , pango
+  , gtk2 # <346
+  , gtk3 # >=346
+  , cairo
 }:
 
-with stdenv.lib;
-
-assert (!libsOnly) -> kernel != null;
+/* NOTICE: ONLY versions 304+ are supported on Triton
+ *
+ * BETA:        361.xx,   xorg <=1.18.x, linux <=4.4
+ * SHORTLIVED:  358.xx,   xorg <=1.18.x, linux <=4.4
+ * LONGLIVED:   352.xx,   xorg <=1.18.x, linux <=4.4 (stable) <- default
+ * LEGACY:      340.xx,   xorg <=1.18.x, linux <=4.4
+ * LEGACY:      304.xx,   xorg <=1.18.x, linux <=4.4
+ * UNSUPPORTED: 173.14.x, xorg <=1.15.x, linux <=3.13
+ * UNSUPPORTED: 96.43.x,  xorg <=1.12.x, linux <=3.7
+ * UNSUPPORTED: 71.86.x,  xorg <=?,      linux <=?
+ *
+ * If your gpu requires a version that is unsupported it is
+ * recommended to use the nouveau driver.
+ *
+ * Information on the GLVND transition: https://goo.gl/4mraRX
+ */
+
+with {
+  inherit (stdenv)
+    isi686
+    isx86_64
+    system;
+  inherit (stdenv.lib)
+    any
+    elem
+    makeLibraryPath
+    optionals
+    optionalString
+    platforms
+    versionAtLeast
+    versionOlder;
+  inherit (builtins.getAttr channel (import ./sources.nix))
+    versionMajor
+    versionMinor
+    sha256i686
+    sha256x86_64;
+};
 
 let
-
-  versionNumber = "361.28";
-
-  # Policy: use the highest stable version as the default (on our master).
-  inherit (stdenv.lib) makeLibraryPath;
-
+  version = "${versionMajor}.${versionMinor}";
+  buildKernelspace = any (n: n == buildConfig) [ "kernelspace" "all" ];
+  buildUserspace = any (n: n == buildConfig) [ "userspace" "all" ];
 in
 
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder.sh;
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "013l9hfjc7gyk5g2v2h71lwjmx4dqlkczsb17cz833fnadcrn4hs";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "1kq335mdmwlgp0lp9z8wrwyh48p2xv2nwdlgfj7b83vsh6ib17a4";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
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
+  "vulkan"
+];
+assert buildKernelspace -> kernel != null;
+assert nvidiasettingsSupport -> (
+  atk != null
+  && gdk_pixbuf != null
+  && glib != null
+  && pango != null
+  && (
+    if versionAtLeast versionMajor "346" then
+      cairo != null
+      && gtk3 != null
+    else
+      gtk2 != null
+  )
+);
+assert libsOnly -> !buildKernelspace;
 
-  inherit versionNumber libsOnly;
-  inherit (stdenv) system;
+stdenv.mkDerivation {
+  name = "nvidia-drivers-${buildConfig}-${version}"
+       + "${optionalString buildKernelspace "-${kernel.version}"}";
+
+  src = fetchurl {
+    url =
+      if system == "i686-linux" then
+        if channel == "vulkan" then
+          "https://developer.nvidia.com/linux32bit"
+        else
+          "http://download.nvidia.com/XFree86/Linux-x86/${version}/" +
+          "NVIDIA-Linux-x86-${version}.run"
+      else if system == "x86_64-linux" then
+        if channel == "vulkan" then
+          "https://developer.nvidia.com/linux64bit"
+        else
+          "http://download.nvidia.com/XFree86/Linux-x86_64/${version}/" +
+          "NVIDIA-Linux-x86_64-${version}-no-compat32.run"
+      else
+        throw "The NVIDIA drivers are not supported for the `${system}` platform";
+    # Remove rename once vulkan is mainlined
+    name = "NVIDIA-${system}-${version}.run";
+    sha256 =
+      if system == "i686-linux" then
+        sha256i686
+      else if system == "x86_64-linux" then
+        sha256x86_64
+      else
+        throw "The NVIDIA drivers are not supported for the `${system}` platform";
+  };
 
-  kernel = if libsOnly then null else kernel.dev;
+  nativeBuildInputs = [
+    makeWrapper
+    nukeReferences
+  ];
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
+  # Make sure anything that isn't declared within the derivation
+  # is inherited so that it is passed to the builder.
+  inherit
+    buildKernelspace
+    buildUserspace
+    libsOnly
+    nvidiasettingsSupport
+    system
+    version
+    versionMajor;
+
+  builder = ./builder-generic.sh;
+
+  libXvPath = optionalString (!libsOnly && nvidiasettingsSupport) (
+    makeLibraryPath [
+      xorg.libXv
+    ]
+  );
+  allLibPath = makeLibraryPath ([
+    stdenv.cc.cc
+    xorg.libX11
+    xorg.libXau
+    xorg.libxcb
+    xorg.libXdmcp
+    xorg.libXext
+    xorg.libXrandr
+    xorg.libXv
+    zlib
+  ] ++ optionals (versionOlder versionMajor "305") [
+    xorg.libXvMC
+  ]);
+  gtkPath = optionalString (!libsOnly && nvidiasettingsSupport) (
+    makeLibraryPath (
+      [
+        atk
+        gdk_pixbuf
+        glib
+        pango
+      ] ++ (
+        if versionAtLeast versionMajor "346" then [
+          cairo
+          gtk3
+        ] else [
+          gtk2
+        ]
+      )
+    )
+  );
 
   dontStrip = true;
 
-  glPath      = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr zlib stdenv.cc.cc];
-
-  gtkPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf cairo ] );
-  programPath = makeLibraryPath [ xorg.libXv ];
-
-  buildInputs = [ perl nukeReferences ];
-
-  disallowedReferences = if libsOnly then [] else [ kernel.dev ];
+  passthru = {
+    inherit
+      version
+      versionMajor;
+    inherit (mesa_noglu)
+      driverSearchPath;
+    nvenc =
+      if versionAtLeast versionMajor "340" then
+        true
+      else
+        false;
+    cudaUVM =
+      # 340.xx supported UVM for both i686 & x86_64
+      if versionAtLeast versionMajor "340"
+         && versionOlder versionMajor "346"
+         && (isi686 || isx86_64) then
+        true
+      # 346.xx+ only supports UVM for x86_64
+      else if versionAtLeast versionMajor "346" && isx86_64 then
+        true
+      else
+        false;
+  };
 
-  meta = with stdenv.lib.meta; {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for NVIDIA graphics cards";
+  meta = with stdenv.lib; {
+    description = "Drivers and Linux kernel modules for NVIDIA graphics cards";
+    homepage = https://www.nvidia.com/object/unix.html;
     license = licenses.unfreeRedistributable;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.vcunat ];
-    priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
+    maintainers = with maintainers; [
+      vcunat
+    ];
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    # Resolves collision w/ xorg-server "lib/xorg/modules/extensions/libglx.so"
+    priority = 4;
   };
 }
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy173.nix b/pkgs/os-specific/linux/nvidia-x11/legacy173.nix
deleted file mode 100644
index 91813d67e1c1..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy173.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{stdenv, fetchurl, kernel, xorg, zlib, gtk, atk, pango, glib, gdk_pixbuf}:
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
-        url = "http://download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}-pkg0.run";
-        sha256 = "08xb7s7cxmj4zv4i3645kjhlhhwxiq6km9ixmsw3vv91f7rkb6d0";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-pkg0.run";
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
-  glPath = stdenv.lib.makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr];
-
-  cudaPath = stdenv.lib.makeLibraryPath [zlib stdenv.cc.cc];
-
-  programPath = stdenv.lib.makeLibraryPath [ gtk atk pango glib gdk_pixbuf xorg.libXv ];
-
-  meta = {
-    homepage = http://www.nvidia.com/object/unix.html;
-    description = "X.org driver and kernel module for Legacy NVIDIA graphics cards";
-    license = stdenv.lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy304.nix b/pkgs/os-specific/linux/nvidia-x11/legacy304.nix
deleted file mode 100644
index 5cf3583e873c..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy304.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xorg, zlib, perl
-, gtk, atk, pango, glib, gdk_pixbuf
-, # Whether to build the libraries only (i.e. not the kernel module or
-  # nvidia-settings).  Used to support 32-bit binaries on 64-bit
-  # Linux.
-  libsOnly ? false
-}:
-
-with stdenv.lib;
-
-let versionNumber = "304.131"; in
-
-stdenv.mkDerivation {
-  name = "nvidia-x11-${versionNumber}${optionalString (!libsOnly) "-${kernel.version}"}";
-
-  builder = ./builder-legacy304.sh;
-
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "1a1d0fsahgijcvs2p59vwhs0dpp7pp2wmvgcs1i7fzl6yyv4nmfj";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "0gpqzb5gvhrcgrp3kph1p0yjkndx9wfzgh5j88ysrlflkv3q4vig";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath = stdenv.lib.makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr];
-
-  cudaPath = stdenv.lib.makeLibraryPath [zlib stdenv.cc.cc];
-
-  programPath = optionalString (!libsOnly) (stdenv.lib.makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf xorg.libXv ] );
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
index fa9d6442e424..000000000000
--- a/pkgs/os-specific/linux/nvidia-x11/legacy340.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ stdenv, fetchurl, kernel ? null, xorg, zlib, perl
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
-  versionNumber = "340.96";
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
-  src =
-    if stdenv.system == "i686-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86/${versionNumber}/NVIDIA-Linux-x86-${versionNumber}.run";
-        sha256 = "13j739gg1igll88xpfsx46m7pan4fwpzx5hqdskkdc0srmw2f3n4";
-      }
-    else if stdenv.system == "x86_64-linux" then
-      fetchurl {
-        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
-        sha256 = "1i0lri76ghhr4c6fdlv5gwzd99n70hv3kw21w51anb55msr9s3r8";
-      }
-    else throw "nvidia-x11 does not support platform ${stdenv.system}";
-
-  inherit versionNumber libsOnly;
-
-  kernel = if libsOnly then null else kernel.dev;
-
-  dontStrip = true;
-
-  glPath      = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr];
-  cudaPath    = makeLibraryPath [zlib stdenv.cc.cc];
-  openclPath  = makeLibraryPath [zlib];
-  allLibPath  = makeLibraryPath [xorg.libXext xorg.libX11 xorg.libXrandr zlib stdenv.cc.cc];
-
-  programPath = optionalString (!libsOnly) (makeLibraryPath
-    [ gtk atk pango glib gdk_pixbuf xorg.libXv ] );
-
-  buildInputs = [ perl ];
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
diff --git a/pkgs/os-specific/linux/nvidia-x11/sources.nix b/pkgs/os-specific/linux/nvidia-x11/sources.nix
new file mode 100644
index 000000000000..8f2b282288b5
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/sources.nix
@@ -0,0 +1,43 @@
+{
+
+  # http://www.nvidia.com/object/unix.html
+
+  "legacy304" = {
+    versionMajor = "304";
+    versionMinor = "131";
+    sha256i686   = "1a1d0fsahgijcvs2p59vwhs0dpp7pp2wmvgcs1i7fzl6yyv4nmfj";
+    sha256x86_64 = "0gpqzb5gvhrcgrp3kph1p0yjkndx9wfzgh5j88ysrlflkv3q4vig";
+  };
+  "legacy340" = {
+    versionMajor = "340";
+    versionMinor = "96";
+    sha256i686   = "13j739gg1igll88xpfsx46m7pan4fwpzx5hqdskkdc0srmw2f3n4";
+    sha256x86_64 = "1i0lri76ghhr4c6fdlv5gwzd99n70hv3kw21w51anb55msr9s3r8";
+  };
+  "long-lived" = {
+    versionMajor = "361";
+    versionMinor = "28";
+    sha256i686   = "013l9hfjc7gyk5g2v2h71lwjmx4dqlkczsb17cz833fnadcrn4hs";
+    sha256x86_64 = "1kq335mdmwlgp0lp9z8wrwyh48p2xv2nwdlgfj7b83vsh6ib17a4";
+  };
+  "short-lived" = {
+    versionMajor = "358";
+    versionMinor = "16";
+    sha256i686   = "1cc0zsri92nz2mznabfd6pqckm9mlbszmysqqqh3w5mipwn898nk";
+    sha256x86_64 = "1xr16faam2zsx8ajwm9g9302m6qjzyjh1zd56g8jhc8jxg8h43sg";
+  };
+  "beta" = {
+    versionMajor = "361";
+    versionMinor = "18";
+    sha256i686   = "1n6nrz59r3dgcpkcpr4yw997fygkpsdbv1x45c30w781w0j1q5s5";
+    sha256x86_64 = "12fi7vb697h38qh0f2j40q76yx9fqk6vwx20zfxhac3fvdhw2sj0";
+  };
+  # https://developer.nvidia.com/vulkan-driver
+  "vulkan" = {
+    versionMajor = "355";
+    versionMinor = "00.29";
+    sha256i686   = "11n5m332krb0fwlqf1zlgs4b2nxxjjk4g1gdc177fga8gr5cvic7";
+    sha256x86_64 = "1n2ad6db6zg7rp6vdf8pz9j92s8d5ac6npyi6bnmia6l5i40391i";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2dda3229158a..853422983c10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10637,12 +10637,26 @@ let
 
     nvidiabl = callPackage ../os-specific/linux/nvidiabl { };
 
-    nvidia_x11_legacy173 = callPackage ../os-specific/linux/nvidia-x11/legacy173.nix { };
-    nvidia_x11_legacy304 = callPackage ../os-specific/linux/nvidia-x11/legacy304.nix { };
-    nvidia_x11_legacy340 = callPackage ../os-specific/linux/nvidia-x11/legacy340.nix { };
-    nvidia_x11_beta      = nvidia_x11; # latest beta is lower version ATM
-                          # callPackage ../os-specific/linux/nvidia-x11/beta.nix { };
-    nvidia_x11           = callPackage ../os-specific/linux/nvidia-x11 { };
+    nvidia_x11_legacy304 = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "legacy304";
+    };
+    nvidia_x11_legacy340 = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "legacy340";
+    };
+    nvidia_x11_long_lived = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "long-lived";
+    };
+    nvidia_x11_short_lived = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "short-lived";
+    };
+    nvidia_x11_beta = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "beta";
+    };
+    nvidia_x11_vulkan = callPackage ../os-specific/linux/nvidia-x11 {
+      channel = "vulkan";
+    };
+    # Alias for compatibility
+    nvidia_x11 = nvidia_x11_long_lived;
 
     rtl8723bs = callPackage ../os-specific/linux/rtl8723bs { };
 
