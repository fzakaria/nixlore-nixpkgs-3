From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nvidia-x11: move the driver derivation into binaries.nix
Date: Sun, 04 Oct 2026 15:02:16 +0000
Message-ID: <570177.patch.11464ecf7dc7@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/11464ecf7dc77f90e39cd0678ce56bf46ff9cfc8
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150216.KSeQ7FzW2qmX5kPpJzJY1O1PdFJbcf9ACM8R0UAfmPs@z>

Move the driver derivation out of generic.nix into binaries.nix, and give the
tool files plain arguments instead of the curried `nvidia_x11: sha256: { ... }`
shape, so the factory can call them directly.

Assisted-by: Zed Agent:DeepSeek V4 Pro
---
 .../os-specific/linux/nvidia-x11/binaries.nix | 233 +++++++++++
 pkgs/os-specific/linux/nvidia-x11/default.nix |  20 +-
 .../linux/nvidia-x11/fabricmanager.nix        |  19 +-
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 384 ++++++------------
 .../linux/nvidia-x11/persistenced.nix         |  23 +-
 .../os-specific/linux/nvidia-x11/settings.nix |  32 +-
 6 files changed, 398 insertions(+), 313 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/binaries.nix

diff --git a/pkgs/os-specific/linux/nvidia-x11/binaries.nix b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
new file mode 100644
index 000000000000..2194b769b8d5
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/binaries.nix
@@ -0,0 +1,233 @@
+{
+  # Package dependencies
+  lib,
+  stdenv,
+  fetchurl,
+  which,
+  libarchive,
+  jq,
+  zstd,
+  pkgs,
+  pkgsi686Linux,
+  config,
+  # Whether to build only userspace libraries (without bin/modsrc/firmware outputs)
+  libsOnly,
+  # don't include the bundled 32-bit libraries on 64-bit platforms,
+  # even if it's in downloaded binary
+  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux",
+  # 32 bit libs only version of this package
+  lib32,
+  # Whether to extract the GSP firmware; datacenter drivers and open
+  # kernel module builds need it
+  firmware ? openSha256 != null || useFabricmanager,
+  # Whether the user accepts the NVIDIA Software License
+  acceptLicense ? config.nvidia.acceptLicense or false,
+  # Hash for open kernel modules; if non-null, allows building
+  # without accepting the proprietary license
+  openSha256,
+  # Driver version and sources
+  version,
+  url,
+  sha256_32bit,
+  sha256_64bit,
+  sha256_aarch64,
+  # Feature flags
+  useGLVND,
+  useProfiles,
+  # Whether this is a datacenter driver (affects pname)
+  useFabricmanager,
+  # Whether this driver supports ibt
+  ibtSupport,
+  # Build customization
+  prePatch,
+  postPatch,
+  patchFlags,
+  patches,
+  preInstall,
+  postInstall,
+  # Whether the build is marked broken
+  broken,
+  brokenOpen,
+  ...
+}:
+
+assert lib.versionOlder version "391" -> sha256_32bit != null;
+
+let
+  # Create a library path string for the given package set
+  libPathFor =
+    pkgs:
+    lib.makeLibraryPath (
+      with pkgs;
+      [
+        libdrm
+        libxext
+        libx11
+        libxv
+        libxrandr
+        libxcb
+        zlib
+        stdenv.cc.cc
+        wayland
+        libgbm
+        libGL
+        openssl
+        dbus # for nvidia-powerd
+      ]
+    );
+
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
+  i686bundled = lib.versionAtLeast version "391" && !disable32Bit;
+
+  libPath = libPathFor pkgs;
+  libPath32 = lib.optionalString i686bundled (libPathFor pkgsi686Linux);
+
+  src =
+    if !acceptLicense && (openSha256 == null) then
+      throwLicense
+    else if stdenv.hostPlatform.system == "x86_64-linux" then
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
+    else if stdenv.hostPlatform.system == "i686-linux" then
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
+    else if stdenv.hostPlatform.system == "aarch64-linux" && sha256_aarch64 != null then
+      fetchurl {
+        urls =
+          if url != null then
+            [ url ]
+          else
+            [
+              "https://us.download.nvidia.com/XFree86/aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+              "https://download.nvidia.com/XFree86/Linux-aarch64/${version}/NVIDIA-Linux-aarch64-${version}${pkgSuffix}.run"
+            ];
+        sha256 = sha256_aarch64;
+      }
+    else
+      throw "nvidia-x11 does not support platform ${stdenv.hostPlatform.system}";
+
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nvidia-${if useFabricmanager then "dc" else "x11"}";
+
+  builder = ./builder.sh;
+
+  inherit src;
+
+  patches = if libsOnly then null else patches;
+  inherit prePatch postPatch patchFlags;
+  inherit preInstall postInstall;
+  inherit version useGLVND useProfiles;
+  inherit (stdenv.hostPlatform) system;
+  inherit i686bundled;
+
+  outputs = [
+    "out"
+  ]
+  ++ lib.optional i686bundled "lib32"
+  ++ lib.optionals (!libsOnly) [
+    "bin"
+    "modsrc"
+  ]
+  ++ lib.optional (!libsOnly && firmware) "firmware";
+  outputDev = if libsOnly then null else "bin";
+
+  # None of the packaged executables reports the driver version without a
+  # loaded driver, so check the unpacked driver itself: its libraries are named
+  # after the version.  This catches an archive whose hash was not updated on a
+  # version bump and which would otherwise be silently reused from the store.
+  # stdenv sets nullglob, so the glob is counted instead of listed.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    if ! { set -- "$out"/lib/*.so."$version"; [ $# -gt 0 ]; }; then
+      echo "no library is named after version $version, the driver archive is not the expected version:" >&2
+      ls "$out/lib" >&2 || true
+      exit 1
+    fi
+    runHook postInstallCheck
+  '';
+
+  dontStrip = true;
+  dontPatchELF = true;
+
+  inherit libPath libPath32;
+
+  nativeBuildInputs = [
+    libarchive
+    jq
+  ]
+  # NVIDIA has changed the compression format of their driver to zstd since version 530.30.02
+  # https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-530-30-02-beta/244406
+  ++ (if (lib.versionAtLeast version "530") then [ zstd ] else [ which ]);
+
+  passthru = {
+    compressFirmware = false;
+    ibtSupport = ibtSupport || (lib.versionAtLeast version "530");
+  }
+  // lib.optionalAttrs (!i686bundled) {
+    inherit lib32;
+  };
+
+  meta = {
+    homepage = "https://www.nvidia.com/object/unix.html";
+    description = "${
+      if useFabricmanager then "Data Center" else "X.org"
+    } userspace driver and tools for NVIDIA cards";
+    license = lib.licenses.unfreeRedistributable;
+    platforms = [
+      "x86_64-linux"
+    ]
+    ++ lib.optionals (sha256_32bit != null) [ "i686-linux" ]
+    ++ lib.optionals (sha256_aarch64 != null) [ "aarch64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryFirmware
+    ];
+    maintainers = with lib.maintainers; [
+      kiskae
+      edwtjo
+    ];
+    priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
+    broken = broken && brokenOpen;
+  };
+})
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index d4ae99c4907f..91542f103eeb 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -11,17 +11,7 @@
 }:
 
 let
-  generic =
-    args:
-    let
-      imported = import ./generic.nix args;
-    in
-    callPackage imported {
-      lib32 =
-        (pkgsi686Linux.callPackage imported {
-          libsOnly = true;
-        }).out;
-    };
+  generic = callPackage ./generic.nix;
 
   selectHighestVersion = a: b: if lib.versionOlder a.version b.version then b else a;
 in
@@ -279,10 +269,10 @@ rec {
     in
     generic {
       version = "340.108";
-      sha256_32bit = "1jkwa1phf0x4sgw8pvr9d6krmmr3wkgwyygrxhdazwyr2bbalci0";
-      sha256_64bit = "06xp6c0sa7v1b82gf0pq0i5p0vdhmm3v964v0ypw36y0nzqx8wf6";
-      settingsSha256 = "0zm29jcf0mp1nykcravnzb5isypm8l8mg2gpsvwxipb7nk1ivy34";
-      persistencedSha256 = "1ax4xn3nmxg1y6immq933cqzw6cj04x93saiasdc0kjlv0pvvnkn";
+      sha256_32bit = "sha256-IDKq1hLZ868a7Pl5z9/kI9eap2kp74v406QDB29QfMo=";
+      sha256_64bit = "sha256-xnHU8bfAm8GvB5uYtEetsG1wSwT4AvcEWmEfpQEztxs=";
+      settingsSha256 = "sha256-ZPgdw7Rn3dj51veJVxFF9Xody/p2q8ymt+FW4JhMon4=";
+      persistencedSha256 = "sha256-dtq9L9hUTsCaVlHpkToBkhn+MRsj4Vqj8eH1aoftpKs=";
       modprobeSha256 = "sha256-aEVCKYliPCk8SJybZ/wcgU8bppmx7tlAUuOaAQqJgeQ=";
       useGLVND = false;
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
index f8192cc146db..8b10f04b0b67 100644
--- a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
@@ -1,5 +1,3 @@
-nvidia_x11: sha256:
-
 {
   stdenv,
   lib,
@@ -8,23 +6,26 @@ nvidia_x11: sha256:
   zlib,
   glibc,
   versionCheckHook,
+  platforms,
+  version,
+  hash,
 }:
 
 let
   sys = lib.concatStringsSep "-" (lib.reverseList (lib.splitString "-" stdenv.system));
   bsys = builtins.replaceStrings [ "_" ] [ "-" ] sys;
-  fmver = nvidia_x11.fabricmanagerVersion;
   ldd = (lib.getBin glibc) + "/bin/ldd";
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fabricmanager";
-  version = fmver;
+  inherit version;
+
   src = fetchurl {
     url =
       "https://developer.download.nvidia.com/compute/nvidia-driver/redist/fabricmanager/"
-      + "${sys}/${pname}-${sys}-${fmver}-archive.tar.xz";
-    inherit sha256;
+      + "${sys}/${finalAttrs.pname}-${sys}-${finalAttrs.version}-archive.tar.xz";
+    inherit hash;
   };
 
   installPhase = ''
@@ -88,8 +89,8 @@ stdenv.mkDerivation rec {
     homepage = "https://www.nvidia.com/object/unix.html";
     description = "Fabricmanager daemon for NVLink initialization and control";
     license = lib.licenses.unfreeRedistributable;
-    platforms = nvidia_x11.meta.platforms;
     mainProgram = "nv-fabricmanager";
     maintainers = with lib.maintainers; [ edwtjo ];
+    inherit platforms;
   };
-}
+})
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 77389ab8047d..fa7e40ba41e6 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -1,20 +1,32 @@
 {
+  # Package dependencies
+  lib,
+  runCommandLocal,
+  patchutils,
+  callPackage,
+  pkgsi686Linux,
+  fetchzip,
+  fetchFromGitHub,
+  libsOnly ? false,
+  # Driver version and sources
   version,
   url ? null,
   sha256_32bit ? null,
   sha256_64bit,
   sha256_aarch64 ? null,
   openSha256 ? null,
+  # Passthru package hashes and versions
   settingsSha256 ? null,
-  settingsVersion ? null,
+  settingsVersion ? version,
   persistencedSha256 ? null,
-  persistencedVersion ? null,
+  persistencedVersion ? version,
   fabricmanagerSha256 ? null,
-  fabricmanagerVersion ? null,
+  fabricmanagerVersion ? version,
   # Every branch of `nvidiaPackages` carries nvidia-modprobe; the NixOS module
   # needs it for its udev rules, so it is not optional.
   modprobeSha256,
-  modprobeVersion ? null,
+  modprobeVersion ? version,
+  # Feature flags
   useGLVND ? true,
   useProfiles ? true,
   preferGtk2 ? false,
@@ -23,7 +35,7 @@
   usePersistenced ? true,
   useFabricmanager ? false,
   ibtSupport ? false,
-
+  # Build customization
   prePatch ? null,
   postPatch ? null,
   patchFlags ? null,
@@ -33,46 +45,48 @@
   postInstall ? null,
   broken ? false,
   brokenOpen ? broken,
-}@args:
-
-{
-  lib,
-  stdenv,
-  runCommandLocal,
-  patchutils,
-  callPackage,
-  pkgs,
-  pkgsi686Linux,
-  fetchurl,
-  fetchzip,
-  fetchFromGitHub,
-  which,
-  libarchive,
-  jq,
-  zstd,
-  # Whether to build only userspace libraries (without bin/modsrc/firmware
-  # outputs). Used to support 32-bit binaries on 64-bit Linux.
-  libsOnly ? false,
-  # don't include the bundled 32-bit libraries on 64-bit platforms,
-  # even if it’s in downloaded binary
-  disable32Bit ? stdenv.hostPlatform.system == "aarch64-linux",
-  # 32 bit libs only version of this package
-  lib32 ? null,
-  # Whether to extract the GSP firmware, datacenter drivers needs to extract the
-  # firmware
-  firmware ? openSha256 != null || useFabricmanager,
-  # Whether the user accepts the NVIDIA Software License
-  config,
-  acceptLicense ? config.nvidia.acceptLicense or false,
 }:
 
-assert lib.versionOlder version "391" -> sha256_32bit != null;
 assert useSettings -> settingsSha256 != null;
 assert usePersistenced -> persistencedSha256 != null;
 assert useFabricmanager -> fabricmanagerSha256 != null;
 assert useFabricmanager -> !useSettings;
 
 let
+  fetchFromGithubOrNvidia =
+    {
+      owner,
+      repo,
+      tag,
+      nvrepo ? repo,
+      nvext ? "bz2",
+      ...
+    }@fetchArgs:
+    let
+      fetchArgs' = removeAttrs fetchArgs [
+        "owner"
+        "repo"
+        "tag"
+        "nvrepo"
+        "nvext"
+      ];
+      baseUrl = "https://github.com/${owner}/${repo}";
+    in
+    fetchzip (
+      fetchArgs'
+      // {
+        urls = [
+          "${baseUrl}/archive/${tag}.tar.gz"
+          "https://download.nvidia.com/XFree86/${nvrepo}/${nvrepo}-${tag}.tar.${nvext}"
+        ];
+        # github and nvidia use different compression algorithms,
+        # use an invalid file extension to force detection.
+        extension = "tar.??";
+        # do not try to retry 4xx errors
+        curlOptsList = [ "--no-retry-all-errors" ];
+      }
+    );
+
   # Rewrites patches meant for the kernel/* folder structure to kernel-open/*
   rewritePatch =
     { from, to }:
@@ -96,189 +110,60 @@ let
           --clean "$patch" > "$out"
       '';
 
-  pkgSuffix = lib.optionalString (lib.versionOlder version "304") "-pkg0";
-  i686bundled = lib.versionAtLeast version "391" && !disable32Bit;
-
-  libPathFor =
-    pkgs:
-    lib.makeLibraryPath (
-      with pkgs;
-      [
-        libdrm
-        libxext
-        libx11
-        libxv
-        libxrandr
-        libxcb
-        zlib
-        stdenv.cc.cc
-        wayland
-        libgbm
-        libGL
-        openssl
-        dbus # for nvidia-powerd
-      ]
-    );
-
-  # maybe silly since we've ignored this previously and just unfree..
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
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nvidia-${if useFabricmanager then "dc" else "x11"}";
-
-  builder = ./builder.sh;
-
-  src =
-    if !acceptLicense && (openSha256 == null) then
-      throwLicense
-    else if stdenv.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        urls =
-          if args ? url then
-            [ args.url ]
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
-          if args ? url then
-            [ args.url ]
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
-          if args ? url then
-            [ args.url ]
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
-  patches = if libsOnly then null else patches;
-  inherit prePatch postPatch patchFlags;
-  inherit preInstall postInstall;
-  inherit version useGLVND useProfiles;
-  inherit (stdenv.hostPlatform) system;
-  inherit i686bundled;
-
-  outputs = [
-    "out"
-  ]
-  ++ lib.optional i686bundled "lib32"
-  ++ lib.optionals (!libsOnly) [
-    "bin"
-    "modsrc"
-  ]
-  ++ lib.optional (!libsOnly && firmware) "firmware";
-  outputDev = if libsOnly then null else "bin";
-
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
-  dontStrip = true;
-  dontPatchELF = true;
-
-  libPath = libPathFor pkgs;
-  libPath32 = lib.optionalString i686bundled (libPathFor pkgsi686Linux);
-
-  nativeBuildInputs = [
-    libarchive
-    jq
-  ]
-  # NVIDIA has changed the compression format of their driver to zstd since version 530.30.02
-  # https://forums.developer.nvidia.com/t/linux-solaris-and-freebsd-driver-530-30-02-beta/244406
-  ++ (if (lib.versionAtLeast version "530") then [ zstd ] else [ which ]);
-
-  passthru =
+  # The main build: extracts libraries, binaries, kernel module sources
+  # and firmware from the NVIDIA driver installer.
+  nvidiaDriver =
     let
-      fetchFromGithubOrNvidia =
-        {
-          owner,
-          repo,
-          tag,
-          nvrepo ? repo,
-          nvext ? "bz2",
-          ...
-        }@args:
-        let
-          args' = removeAttrs args [
-            "owner"
-            "repo"
-            "tag"
-            "nvrepo"
-            "nvext"
-          ];
-          baseUrl = "https://github.com/${owner}/${repo}";
-        in
-        fetchzip (
-          args'
-          // {
-            urls = [
-              "${baseUrl}/archive/${tag}.tar.gz"
-              "https://download.nvidia.com/XFree86/${nvrepo}/${nvrepo}-${tag}.tar.${nvext}"
-            ];
-            # github and nvidia use different compression algorithms,
-            #  use an invalid file extension to force detection.
-            extension = "tar.??";
-            # do not try to retry 4xx errors
-            curlOptsList = [ "--no-retry-all-errors" ];
-          }
-        );
+      # Driver arguments shared between the main build and the i686 lib32 build
+      driverArgs = {
+        inherit
+          version
+          url
+          sha256_32bit
+          sha256_64bit
+          sha256_aarch64
+          openSha256
+          useGLVND
+          useProfiles
+          useFabricmanager
+          ibtSupport
+          prePatch
+          postPatch
+          patchFlags
+          patches
+          preInstall
+          postInstall
+          broken
+          brokenOpen
+          ;
+      };
     in
-    {
+    callPackage ./binaries.nix (
+      driverArgs
+      // {
+        inherit libsOnly;
+        lib32 =
+          (pkgsi686Linux.callPackage ./binaries.nix (
+            driverArgs
+            // {
+              libsOnly = true;
+              lib32 = null;
+              firmware = false;
+            }
+          )).out;
+      }
+    );
+in
+nvidiaDriver.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    passthru = lib.recursiveUpdate prevAttrs.passthru {
       mod =
         if !libsOnly then
           callPackage ./kernel-modules.nix {
             open = false;
             nvidia_x11 = finalAttrs.finalPackage;
-            # build files already patched when building the main package, so no need to patch them again
+            # build files already patched when building the main package,
+            # so no need to patch them again
             patches = [ ];
             inherit broken fetchFromGithubOrNvidia;
           }
@@ -302,21 +187,24 @@ stdenv.mkDerivation (finalAttrs: {
       ) openSha256;
       settings =
         if useSettings then
-          (if settings32Bit then pkgsi686Linux.callPackage else callPackage)
-            (import ./settings.nix finalAttrs.finalPackage settingsSha256)
-            {
-              withGtk2 = preferGtk2;
-              withGtk3 = !preferGtk2;
-              fetchFromGitHub = fetchFromGithubOrNvidia;
-            }
+          (if settings32Bit then pkgsi686Linux.callPackage else callPackage) ./settings.nix {
+            nvidia_x11 = finalAttrs.finalPackage;
+            version = settingsVersion;
+            hash = settingsSha256;
+            withGtk2 = preferGtk2;
+            withGtk3 = !preferGtk2;
+            inherit fetchFromGithubOrNvidia;
+          }
         else
           { };
       persistenced =
         if usePersistenced then
           lib.mapNullable (
             hash:
-            callPackage (import ./persistenced.nix finalAttrs.finalPackage hash) {
-              fetchFromGitHub = fetchFromGithubOrNvidia;
+            callPackage ./persistenced.nix {
+              version = persistencedVersion;
+              inherit fetchFromGithubOrNvidia hash;
+              platforms = finalAttrs.finalPackage.meta.platforms;
             }
           ) persistencedSha256
         else
@@ -324,49 +212,27 @@ stdenv.mkDerivation (finalAttrs: {
       fabricmanager =
         if useFabricmanager then
           lib.mapNullable (
-            hash: callPackage (import ./fabricmanager.nix finalAttrs.finalPackage hash) { }
+            hash:
+            callPackage ./fabricmanager.nix {
+              version = fabricmanagerVersion;
+              inherit hash;
+              platforms = finalAttrs.finalPackage.meta.platforms;
+            }
           ) fabricmanagerSha256
         else
           { };
       modprobe = callPackage ./modprobe.nix {
         inherit fetchFromGithubOrNvidia;
         hash = modprobeSha256;
-        version = if modprobeVersion != null then modprobeVersion else finalAttrs.version;
+        version = modprobeVersion;
         nvidia_x11 = finalAttrs.finalPackage;
       };
-      settingsVersion = if settingsVersion != null then settingsVersion else finalAttrs.version;
-      persistencedVersion =
-        if persistencedVersion != null then persistencedVersion else finalAttrs.version;
-      fabricmanagerVersion =
-        if fabricmanagerVersion != null then fabricmanagerVersion else finalAttrs.version;
-      modprobeVersion = if modprobeVersion != null then modprobeVersion else finalAttrs.version;
-      compressFirmware = false;
-      ibtSupport = ibtSupport || (lib.versionAtLeast version "530");
-    }
-    // lib.optionalAttrs (!i686bundled) {
-      inherit lib32;
+      inherit
+        settingsVersion
+        persistencedVersion
+        fabricmanagerVersion
+        modprobeVersion
+        ;
     };
-
-  meta = {
-    homepage = "https://www.nvidia.com/object/unix.html";
-    description = "${
-      if useFabricmanager then "Data Center" else "X.org"
-    } driver and kernel module for NVIDIA cards";
-    license = lib.licenses.unfreeRedistributable;
-    platforms = [
-      "x86_64-linux"
-    ]
-    ++ lib.optionals (sha256_32bit != null) [ "i686-linux" ]
-    ++ lib.optionals (sha256_aarch64 != null) [ "aarch64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [
-      binaryNativeCode
-      binaryFirmware
-    ];
-    maintainers = with lib.maintainers; [
-      kiskae
-      edwtjo
-    ];
-    priority = 4; # resolves collision with xorg-server's "lib/xorg/modules/extensions/libglx.so"
-    broken = broken && brokenOpen;
-  };
-})
+  }
+)
diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index e0f22055f31c..8603fb22f05d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -1,29 +1,30 @@
-nvidia_x11: sha256:
-
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGithubOrNvidia,
   buildPackages,
   m4,
   pkg-config,
   addDriverRunpath,
   libtirpc,
+  platforms,
+  version,
+  hash,
   versionCheckHook,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nvidia-persistenced";
-  version = nvidia_x11.persistencedVersion;
+  inherit version;
 
-  src = fetchFromGitHub {
+  src = fetchFromGithubOrNvidia {
     owner = "NVIDIA";
     repo = "nvidia-persistenced";
-    tag = nvidia_x11.persistencedVersion;
-    inherit sha256;
+    tag = finalAttrs.version;
+    inherit hash;
   };
 
-  env = lib.optionalAttrs (lib.versionOlder nvidia_x11.persistencedVersion "450.51") {
+  env = lib.optionalAttrs (lib.versionOlder finalAttrs.version "450.51") {
     NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
     NIX_LDFLAGS = toString [ "-ltirpc" ];
   };
@@ -66,8 +67,8 @@ stdenv.mkDerivation {
     homepage = "https://github.com/NVIDIA/nvidia-persistenced";
     description = "NVIDIA driver persistence daemon";
     license = lib.licenses.mit;
-    platforms = nvidia_x11.meta.platforms;
     maintainers = [ ];
     mainProgram = "nvidia-persistenced";
+    inherit platforms;
   };
-}
+})
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 21d2a90af7d8..1f3995adf29f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -1,9 +1,7 @@
-nvidia_x11: sha256:
-
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGithubOrNvidia,
   fetchpatch,
   pkg-config,
   m4,
@@ -21,17 +19,20 @@ nvidia_x11: sha256:
   libglvnd,
   wrapGAppsHook3,
   addDriverRunpath,
+  nvidia_x11,
   versionCheckHook,
+  version,
+  hash,
   withGtk2 ? false,
   withGtk3 ? true,
 }:
 
 let
-  src = fetchFromGitHub {
+  src = fetchFromGithubOrNvidia {
     owner = "NVIDIA";
     repo = "nvidia-settings";
-    tag = nvidia_x11.settingsVersion;
-    inherit sha256;
+    tag = version;
+    inherit hash;
   };
 
   meta = {
@@ -41,8 +42,7 @@ let
 
   libXNVCtrl = stdenv.mkDerivation {
     pname = "libXNVCtrl";
-    version = nvidia_x11.settingsVersion;
-    inherit src;
+    inherit version src;
 
     buildInputs = [
       libxrandr
@@ -75,7 +75,7 @@ let
     patches = [
       # Patch the Makefile to also produce a shared library.
       (
-        if lib.versionOlder nvidia_x11.settingsVersion "400" then
+        if lib.versionOlder version "400" then
           ./libxnvctrl-build-shared-3xx.patch
         else
           ./libxnvctrl-build-shared.patch
@@ -111,22 +111,16 @@ in
 
 stdenv.mkDerivation {
   pname = "nvidia-settings";
-  version = nvidia_x11.settingsVersion;
-
-  inherit src;
+  inherit version src;
 
   patches =
-    lib.optional (lib.versionOlder nvidia_x11.settingsVersion "440") (fetchpatch {
+    lib.optional (lib.versionOlder version "440") (fetchpatch {
       # fixes "multiple definition of `VDPAUDeviceFunctions'" linking errors
       url = "https://github.com/NVIDIA/nvidia-settings/commit/a7c1f5fce6303a643fadff7d85d59934bd0cf6b6.patch";
       hash = "sha256-ZwF3dRTYt/hO8ELg9weoz1U/XcU93qiJL2d1aq1Jlak=";
     })
     ++
-      lib.optional
-        (
-          (lib.versionAtLeast nvidia_x11.settingsVersion "515.43.04")
-          && (lib.versionOlder nvidia_x11.settingsVersion "545.29")
-        )
+      lib.optional ((lib.versionAtLeast version "515.43.04") && (lib.versionOlder version "545.29"))
         (fetchpatch {
           # fix wayland support for compositors that use wl_output version 4
           url = "https://github.com/NVIDIA/nvidia-settings/pull/99/commits/2e0575197e2b3247deafd2a48f45afc038939a06.patch";
@@ -170,7 +164,7 @@ stdenv.mkDerivation {
     dbus
     vulkan-headers
   ]
-  ++ lib.optionals (withGtk2 || lib.versionOlder nvidia_x11.settingsVersion "525.53") [ gtk2 ]
+  ++ lib.optionals (withGtk2 || lib.versionOlder version "525.53") [ gtk2 ]
   ++ lib.optionals withGtk3 [
     gtk3
     librsvg
