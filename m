From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nvidia-x11: unpack the installer into a source derivation
Date: Sun, 04 Oct 2026 15:02:18 +0000
Message-ID: <570177.patch.93f00183f6c1@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/93f00183f6c11494c36571d888dc98a1d0a83b07
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150218.rbtFCQ4tUD8NF_pq72VKkVPPczkwho26jOuLM5ICH1k@z>

The installer is a Makeself archive and both the userspace build and the
proprietary kernel module build need the tree inside it. Unpack it once, in its
own derivation, instead of through a builder script that every consumer carries.
The open kernel module does not need it.
Assisted-by: omp:DeepSeek V4.1 Flash
---
 .../os-specific/linux/nvidia-x11/binaries.nix | 107 +-----------
 pkgs/os-specific/linux/nvidia-x11/builder.sh  |  16 --
 pkgs/os-specific/linux/nvidia-x11/default.nix |   4 +-
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  45 +++--
 .../linux/nvidia-x11/installer.nix            | 160 ++++++++++++++++++
 .../linux/nvidia-x11/kernel-modules.nix       |  32 +++-
 6 files changed, 224 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/installer.nix

diff --git a/pkgs/os-specific/linux/nvidia-x11/binaries.nix b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
index 2194b769b8d5..751f54ad2bfb 100644
--- a/pkgs/os-specific/linux/nvidia-x11/binaries.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
@@ -2,15 +2,13 @@
   # Package dependencies
   lib,
   stdenv,
-  fetchurl,
   which,
-  libarchive,
   jq,
-  zstd,
   pkgs,
   pkgsi686Linux,
-  config,
-  # Whether to build only userspace libraries (without bin/modsrc/firmware outputs)
+  # The unpacked driver installer, shared with the kernel module build.
+  src,
+  # Whether to build only userspace libraries (without bin/firmware outputs)
   libsOnly,
   # don't include the bundled 32-bit libraries on 64-bit platforms,
   # even if it's in downloaded binary
@@ -20,16 +18,12 @@
   # Whether to extract the GSP firmware; datacenter drivers and open
   # kernel module builds need it
   firmware ? openSha256 != null || useFabricmanager,
-  # Whether the user accepts the NVIDIA Software License
-  acceptLicense ? config.nvidia.acceptLicense or false,
   # Hash for open kernel modules; if non-null, allows building
   # without accepting the proprietary license
   openSha256,
   # Driver version and sources
   version,
-  url,
   sha256_32bit,
-  sha256_64bit,
   sha256_aarch64,
   # Feature flags
   useGLVND,
@@ -45,9 +39,6 @@
   patches,
   preInstall,
   postInstall,
-  # Whether the build is marked broken
-  broken,
-  brokenOpen,
   ...
 }:
 
@@ -76,74 +67,11 @@ let
       ]
     );
 
-  # Throw an error about license acceptance
-  throwLicense = throw ''
-    Use of NVIDIA Software requires license acceptance of the license:
-
-      - License For Customer Use of NVIDIA Software [1]
-
-    You can express acceptance by setting acceptLicense to true your nixpkgs.config.
-    Example:
-
-      configuration.nix:
-        nixpkgs.config.allowUnfree = true;
-        nixpkgs.config.nvidia.acceptLicense = true;
-
-      config.nix:
-        allowUnfree = true;
-        nvidia.acceptLicense = true;
-
-    [1]: https://www.nvidia.com/content/DriverDownloads/licence.php?lang=us
-  '';
-
-  pkgSuffix = lib.optionalString (lib.versionOlder version "304") "-pkg0";
   i686bundled = lib.versionAtLeast version "391" && !disable32Bit;
 
   libPath = libPathFor pkgs;
   libPath32 = lib.optionalString i686bundled (libPathFor pkgsi686Linux);
 
-  src =
-    if !acceptLicense && (openSha256 == null) then
-      throwLicense
-    else if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        urls =
-          if url != null then
-            [ url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_64bit;
-      }
-    else if stdenv.hostPlatform.system == "i686-linux" then
-      fetchurl {
-        urls =
-          if url != null then
-            [ url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_32bit;
-      }
-    else if stdenv.hostPlatform.system == "aarch64-linux" && sha256_aarch64 != null then
-      fetchurl {
-        urls =
-          if url != null then
-            [ url ]
-          else
-            [
-              "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
-              "https://download.nvidia.com/XFree86/Linux-aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
-            ];
-        sha256 = sha256_aarch64;
-      }
-    else
-      throw "nvidia-x11 does not support platform ${stdenv.hostPlatform.system}";
-
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -164,41 +92,21 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ]
   ++ lib.optional i686bundled "lib32"
-  ++ lib.optionals (!libsOnly) [
-    "bin"
-    "modsrc"
-  ]
+  ++ lib.optionals (!libsOnly) [ "bin" ]
   ++ lib.optional (!libsOnly && firmware) "firmware";
   outputDev = if libsOnly then null else "bin";
 
-  # None of the packaged executables reports the driver version without a
-  # loaded driver, so check the unpacked driver itself: its libraries are named
-  # after the version.  This catches an archive whose hash was not updated on a
-  # version bump and which would otherwise be silently reused from the store.
-  # stdenv sets nullglob, so the glob is counted instead of listed.
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    if ! { set -- "$out"/lib/*.so."$version"; [ $# -gt 0 ]; }; then
-      echo "no library is named after version $version, the driver archive is not the expected version:" >&2
-      ls "$out/lib" >&2 || true
-      exit 1
-    fi
-    runHook postInstallCheck
-  '';
-
   dontStrip = true;
   dontPatchELF = true;
 
   inherit libPath libPath32;
 
   nativeBuildInputs = [
-    libarchive
     jq
   ]
-  # NVIDIA has changed the compression format of their driver to zstd since version 530.30.02
-  # https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-530-30-02-beta/244406
-  ++ (if (lib.versionAtLeast version "530") then [ zstd ] else [ which ]);
+  # Drivers older than 530 need `which` in the build, see
+  # https://github.com/NixOS/nixpkgs/pull/498612#discussion_r3064133935
+  ++ lib.optional (lib.versionOlder version "530") [ which ];
 
   passthru = {
     compressFirmware = false;
@@ -228,6 +136,5 @@ stdenv.mkDerivation (finalAttrs: {
       edwtjo
     ];
     priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
-    broken = broken && brokenOpen;
   };
 })
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index c69ccaca5d91..0b5e6bccf945 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -1,14 +1,3 @@
-unpackManually() {
-    skip=$(sed 's/^skip=//; t; d' $src)
-    tail -n +$skip $src | bsdtar xvf -
-    sourceRoot=.
-}
-
-
-unpackFile() {
-    sh $src -x || unpackManually
-}
-
 
 installPhase() {
     runHook preInstall
@@ -132,11 +121,6 @@ installPhase() {
         fi
     fi
 
-    # Install the proprietary kernel module build files.
-    if [ -n "$modsrc" ]; then
-        cp -r kernel $modsrc
-    fi
-
     if [ -n "$firmware" ]; then
         # Install the GSP firmware
         install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/*.bin
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 91542f103eeb..7da5d9aafc71 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -225,7 +225,7 @@ rec {
         "kernel-6.18-nv_workqueue_flush.patch"
         "kernel-7.0.patch"
       ];
-      broken = kernel.kernelAtLeast "7.2";
+      brokenAbove = "7.2";
 
       # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
       # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
@@ -276,7 +276,7 @@ rec {
       modprobeSha256 = "sha256-aEVCKYliPCk8SJybZ/wcgU8bppmx7tlAUuOaAQqJgeQ=";
       useGLVND = false;
 
-      broken = kernel.kernelAtLeast "6.19";
+      brokenAbove = "6.19";
       patches = map (patch: "${aurPatches}/${patch}") patchset ++ [
         (replaceVars ./legacy340-for-nix-kernel-modules.patch {
           inherit (builtins) storeDir;
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 61b1fb35bdd4..f67697af577d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -4,9 +4,11 @@
   runCommandLocal,
   patchutils,
   callPackage,
+  kernel,
   pkgsi686Linux,
   fetchzip,
   fetchFromGitHub,
+
   libsOnly ? false,
   # Driver version and sources
   version,
@@ -43,8 +45,9 @@
   patchesOpen ? [ ],
   preInstall ? null,
   postInstall ? null,
-  broken ? false,
-  brokenOpen ? broken,
+  # Kernel modules from these sources do not build against this kernel version
+  # or newer. The userspace libraries have no such limit.
+  brokenAbove ? null,
 }:
 
 assert useSettings -> settingsSha256 != null;
@@ -53,6 +56,21 @@ assert useFabricmanager -> fabricmanagerSha256 != null;
 assert useFabricmanager -> !useSettings;
 
 let
+  # The installer is a Makeself archive that both the userspace build and the
+  # kernel module build read, so it is unpacked once, for each platform.
+  installerArgs = {
+    inherit
+      version
+      url
+      sha256_32bit
+      sha256_64bit
+      sha256_aarch64
+      openSha256
+      ;
+  };
+
+  modulesBroken = brokenAbove != null && kernel.kernelAtLeast brokenAbove;
+
   fetchFromGithubOrNvidia =
     {
       owner,
@@ -118,9 +136,7 @@ let
       driverArgs = {
         inherit
           version
-          url
           sha256_32bit
-          sha256_64bit
           sha256_aarch64
           openSha256
           useGLVND
@@ -133,19 +149,19 @@ let
           patches
           preInstall
           postInstall
-          broken
-          brokenOpen
           ;
       };
     in
     callPackage ./binaries.nix (
       driverArgs
       // {
+        src = callPackage ./installer.nix installerArgs;
         inherit libsOnly;
         lib32 =
           (pkgsi686Linux.callPackage ./binaries.nix (
             driverArgs
             // {
+              src = pkgsi686Linux.callPackage ./installer.nix installerArgs;
               libsOnly = true;
               lib32 = null;
               firmware = false;
@@ -161,11 +177,11 @@ nvidiaDriver.overrideAttrs (
         if !libsOnly then
           callPackage ./kernel-modules.nix {
             open = false;
-            nvidia_x11 = finalAttrs.finalPackage;
-            # build files already patched when building the main package,
-            # so no need to patch them again
-            patches = [ ];
-            inherit broken fetchFromGithubOrNvidia;
+            inherit fetchFromGithubOrNvidia;
+            inherit prePatch patches patchFlags;
+            version = finalAttrs.finalPackage.version;
+            src = finalAttrs.finalPackage.src;
+            broken = modulesBroken;
           }
         else
           { };
@@ -174,14 +190,17 @@ nvidiaDriver.overrideAttrs (
         callPackage ./kernel-modules.nix {
           open = true;
           inherit hash;
-          nvidia_x11 = finalAttrs.finalPackage;
+          version = finalAttrs.finalPackage.version;
+          src = finalAttrs.finalPackage.src;
+          patchFlags = null;
+          prePatch = null;
           patches =
             (map (rewritePatch {
               from = "kernel";
               to = "kernel-open";
             }) patches)
             ++ patchesOpen;
-          broken = brokenOpen;
+          broken = modulesBroken;
           inherit fetchFromGithubOrNvidia;
         }
       ) openSha256;
diff --git a/pkgs/os-specific/linux/nvidia-x11/installer.nix b/pkgs/os-specific/linux/nvidia-x11/installer.nix
new file mode 100644
index 000000000000..b46f4dfe979b
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/installer.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  runCommand,
+  fetchurl,
+  config,
+  # Only the decompressor and the fallback tarball reader are missing from the
+  # stdenv's default PATH; the preamble's sh/tail/sed/awk/tar/cksum are in it.
+  libarchive,
+  which,
+  zstd,
+  # Only for the host platform, since unpacking needs no C compiler
+  stdenvNoCC,
+  version,
+  url ? null,
+  sha256_32bit ? null,
+  sha256_64bit,
+  sha256_aarch64 ? null,
+  acceptLicense ? config.nvidia.acceptLicense or false,
+  openSha256 ? null,
+}:
+
+let
+  # Throw an error about license acceptance
+  throwLicense = throw ''
+    Use of NVIDIA Software requires license acceptance of the license:
+
+      - License For Customer Use of NVIDIA Software [1]
+
+    You can express acceptance by setting acceptLicense to true your nixpkgs.config.
+    Example:
+
+      configuration.nix:
+        nixpkgs.config.allowUnfree = true;
+        nixpkgs.config.nvidia.acceptLicense = true;
+
+      config.nix:
+        allowUnfree = true;
+        nvidia.acceptLicense = true;
+
+    [1]: https://www.nvidia.com/content/DriverDownloads/licence.php?lang=us
+  '';
+
+  pkgSuffix = lib.optionalString (lib.versionOlder version "304") "-pkg0";
+
+  inherit (stdenvNoCC.hostPlatform) system;
+
+  installer =
+    if !acceptLicense && openSha256 == null then
+      throwLicense
+    else if system == "x86_64-linux" then
+      fetchurl {
+        urls =
+          if url != null then
+            [ url ]
+          else
+            [
+              "https://us.download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
+              "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run"
+            ];
+        sha256 = sha256_64bit;
+      }
+    else if system == "i686-linux" && sha256_32bit != null then
+      fetchurl {
+        urls =
+          if url != null then
+            [ url ]
+          else
+            [
+              "https://us.download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
+              "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run"
+            ];
+        sha256 = sha256_32bit;
+      }
+    else if system == "aarch64-linux" && sha256_aarch64 != null then
+      fetchurl {
+        urls =
+          if url != null then
+            [ url ]
+          else
+            [
+              "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+              "https://download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+            ];
+        sha256 = sha256_aarch64;
+      }
+    else
+      throw "nvidia-x11 does not support platform ${system}";
+in
+runCommand "nvidia-installer-source-${version}"
+  {
+    src = installer;
+
+    nativeBuildInputs = [
+      libarchive
+    ]
+    # Older installers' preamble needs `which`; from 530 on the payload is
+    # zstd-compressed.
+    ++ lib.optional (lib.versionOlder version "530") which
+    ++ lib.optional (lib.versionAtLeast version "530") zstd;
+
+    passthru.is32Bit = system == "i686-linux";
+
+    meta = {
+      homepage = "https://www.nvidia.com/object/unix.html";
+      description = "Unpacked NVIDIA driver installer, shared by the userspace and kernel module builds";
+      # The contents are the proprietary driver, so this must not look like a
+      # free package: Hydra and the release eval filter on this and skip it.
+      license = lib.licenses.unfreeRedistributable;
+      platforms = [
+        "x86_64-linux"
+      ]
+      ++ lib.optional (sha256_32bit != null) "i686-linux"
+      ++ lib.optional (sha256_aarch64 != null) "aarch64-linux";
+      sourceProvenance = with lib.sourceTypes; [
+        binaryNativeCode
+        binaryFirmware
+      ];
+    };
+  }
+  ''
+    # The installer is a Makeself archive. Unpack it once so both the userspace
+    # build and the kernel module build read the same tree.
+
+    # Every installer is a shell script, but not every one is called `.run`:
+    # the Vulkan developer driver comes as `vulkan-beta-<version>-linux`.
+    if ! head -c 2 "$src" | grep -q '#!'; then
+      echo "$src is not a shell archive" >&2
+      exit 1
+    fi
+
+    extracted=$(mktemp -d)
+    cd "$extracted"
+
+    if ! sh "$src" -x; then
+      echo "the installer's own extraction step failed; extracting the embedded tarball" >&2
+
+      # The archive also embeds a plain tarball after a `skip=` line
+      skip=$(sed 's/^skip=//; t; d' "$src")
+      tail -n +"$skip" "$src" | bsdtar xvf -
+    fi
+
+    # A Makeself extractor leaves one directory holding the payload; the
+    # consumers expect its contents at the source root.
+    if [ "$(ls -A | wc -l)" -eq 1 ] && [ -d "$(ls -A)" ]; then
+      payload=$(ls -A)
+    else
+      payload=.
+    fi
+
+    mkdir -p $out
+    cp -a "$payload"/. $out/
+
+    # No packaged executable reports the driver version without a loaded driver, so
+    # check that the unpacked libraries are named after it, catching a stale archive.
+    if ! { set -- "$out"/*.so."${version}"; [ $# -gt 0 ]; }; then
+      echo "no library is named after version ${version}, the driver archive is not the expected version:" >&2
+      ls "$out" >&2 || true
+      exit 1
+    fi
+  ''
diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index be6e02714acb..997c42593985 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -4,9 +4,14 @@
   fetchFromGithubOrNvidia,
   kernel,
   kernelModuleMakeFlags,
-  nvidia_x11,
   open,
+  # Driver version and the archive it came from; the proprietary module is
+  # built from the same installer as the userspace libraries.
+  version,
+  src ? null,
   patches,
+  patchFlags ? null,
+  prePatch ? null,
   broken,
   hash ? null,
   kmod,
@@ -16,14 +21,14 @@ assert open -> hash != null;
 
 stdenv.mkDerivation {
   pname = "nvidia-${if open then "open" else "kernel-modules"}";
-  version = "${nvidia_x11.version}-${kernel.version}";
+  version = "${version}-${kernel.version}";
 
   src =
     if open then
       fetchFromGithubOrNvidia {
         owner = "NVIDIA";
         repo = "open-gpu-kernel-modules";
-        tag = nvidia_x11.version;
+        tag = version;
         nvrepo = "NVIDIA-kernel-module-source";
         nvext = "xz";
         inherit hash;
@@ -31,9 +36,11 @@ stdenv.mkDerivation {
         postFetch = "rm -rf $out/.github $out/CHANGELOG.md";
       }
     else
-      nvidia_x11.modsrc;
+      src;
 
-  inherit patches;
+  driverVersion = version;
+
+  inherit patches patchFlags prePatch;
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
@@ -47,6 +54,10 @@ stdenv.mkDerivation {
       "DATE="
       "TARGET_ARCH=${stdenv.hostPlatform.parsed.cpu.name}"
     ]
+    # Proprietary sources are in kernel/ while the open ones recurse into kernel-open/
+    ++ lib.optionals (!open) [
+      "--directory=kernel"
+    ]
     ++ lib.optionals stdenv.cc.isClang [
       "C_INCLUDE_PATH=${lib.getLib stdenv.cc.cc}/lib/clang/${lib.versions.major stdenv.cc.cc.version}/include"
     ];
@@ -70,8 +81,8 @@ stdenv.mkDerivation {
       exit 1
     fi
     got=$(modinfo -F version "$module")
-    if [ "$got" != "${nvidia_x11.version}" ]; then
-      echo "nvidia.ko reports version '$got', expected '${nvidia_x11.version}'" >&2
+    if [ "$got" != "$driverVersion" ]; then
+      echo "nvidia.ko reports version '$got', expected '$driverVersion'" >&2
       exit 1
     fi
     runHook postInstallCheck
@@ -82,7 +93,10 @@ stdenv.mkDerivation {
   meta = {
     description = "NVIDIA Linux ${lib.optionalString open "Open "}GPU Kernel Modules";
     homepage =
-      if open then "https://github.com/NVIDIA/open-gpu-kernel-modules" else nvidia_x11.meta.homepage;
+      if open then
+        "https://github.com/NVIDIA/open-gpu-kernel-modules"
+      else
+        "https://www.nvidia.com/object/unix.html";
     license =
       if open then
         with lib.licenses;
@@ -91,7 +105,7 @@ stdenv.mkDerivation {
           mit
         ]
       else
-        nvidia_x11.meta.license;
+        lib.licenses.unfreeRedistributable;
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
