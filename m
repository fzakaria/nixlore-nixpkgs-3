From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nvidia-modprobe: move to linuxPackages.nvidiaPackages
Date: Sun, 04 Oct 2026 15:02:14 +0000
Message-ID: <570177.patch.371c93371755@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/371c933717559ee3945ea0ee3c3111a1e885140e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-modprobe matches the driver it belongs to, so it moves into that driver's
branch next to the other tools, as nvidiaPackages.<branch>.modprobe. The NixOS
module takes it from cfg.package.modprobe for its udev rules, so every branch
has to carry it, and `modprobeSha256` is a required argument. The module also
asserts that the selected package provides nvidia-modprobe.

pkgs.nvidia-modprobe becomes a warning alias for
linuxPackages.nvidiaPackages.latest.modprobe.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 doc/release-notes/rl-2705.section.md          |  5 ++
 .../manual/release-notes/rl-2705.section.md   | 14 +++++
 nixos/modules/hardware/video/nvidia.nix       | 12 +++--
 pkgs/by-name/nv/nvidia-modprobe/package.nix   | 51 ------------------
 pkgs/os-specific/linux/nvidia-x11/default.nix | 13 +++++
 pkgs/os-specific/linux/nvidia-x11/generic.nix | 11 ++++
 .../os-specific/linux/nvidia-x11/modprobe.nix | 53 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 8 files changed, 105 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/nv/nvidia-modprobe/package.nix
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/modprobe.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bb757c7658de..c2fee745cb3e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,11 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- `nvidia-modprobe` now comes from the driver branch:
+  `linuxPackages.nvidiaPackages.<branch>.modprobe`. The old name
+  `pkgs.nvidia-modprobe` is a warning alias for
+  `linuxPackages.nvidiaPackages.latest.modprobe`.
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index ae35eb194450..76513f1fd61c 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -45,6 +45,20 @@
     };
   ```
 
+- `linuxPackages.nvidiaPackages.mkDriver` now requires `modprobeSha256`:
+  nvidia-modprobe ships with the driver, and the NixOS module uses
+  `config.hardware.nvidia.package.modprobe` for its udev rules. A declaration
+  that omits it fails with a message saying so.
+
+  ```diff
+    hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
+      version = "595.104.02";
+      sha256_64bit = "…";
+  +   modprobeSha256 = "…";      # nvidia-modprobe now ships with the driver
+      …
+    };
+  ```
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 32bb250da94e..d57722d0ccfa 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -503,6 +503,10 @@ in
                 Set hardware.nvidia.open = false or choose a package branch with open module support.
               '';
             }
+            {
+              assertion = (cfg.package.modprobe or null) != null;
+              message = "The selected NVIDIA package does not provide nvidia-modprobe. Pass `modprobeSha256` to `mkDriver`; see pkgs/os-specific/linux/nvidia-x11/README.md.";
+            }
           ];
           boot = {
             blacklistedKernelModules = [
@@ -536,10 +540,10 @@ in
           services.udev.extraRules = ''
             # nvidia-modprobe honors the driver's device-file parameters.
             ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia|nvidia_modeset|nvidia_uvm", RUN+="${pkgs.coreutils}/bin/mkdir -m 755 -p /dev/char"
-            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia", RUN+="${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -c 255"
-            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'for i in $$(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do ${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -c $${i} || exit; done'"
-            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia_modeset", RUN+="${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -m"
-            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia_uvm", RUN+="${pkgs.nvidia-modprobe}/bin/nvidia-modprobe -u -c 0"
+            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia", RUN+="${lib.getExe cfg.package.modprobe} -c 255"
+            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia", RUN+="${pkgs.runtimeShell} -c 'for i in $$(cat /proc/driver/nvidia/gpus/*/information | grep Minor | cut -d \  -f 4); do ${lib.getExe cfg.package.modprobe} -c $${i} || exit; done'"
+            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia_modeset", RUN+="${lib.getExe cfg.package.modprobe} -m"
+            ACTION=="add", SUBSYSTEM=="module", KERNEL=="nvidia_uvm", RUN+="${lib.getExe cfg.package.modprobe} -u -c 0"
           '';
           hardware.graphics =
             let
diff --git a/pkgs/by-name/nv/nvidia-modprobe/package.nix b/pkgs/by-name/nv/nvidia-modprobe/package.nix
deleted file mode 100644
index 70d353da38cf..000000000000
--- a/pkgs/by-name/nv/nvidia-modprobe/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  gnum4,
-  versionCheckHook,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nvidia-modprobe";
-  version = "615.71.09";
-
-  src = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "nvidia-modprobe";
-    tag = finalAttrs.version;
-    hash = "sha256-aj8GeAdRqX5/zSHkaqfETjklbphVR7EH1oEqABQIlOs=";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/ooonea/nvidia-modprobe/commit/450f0c15ad9229fe5f4d3f80ae4d95e42d9c038e.patch";
-      hash = "sha256-SKJqt2MJDQxzRnfGcgB9oJHyt6Rwrm4hLh9zgIPEv/0=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace utils.mk \
-      --replace-fail \
-        "/usr/local" \
-        "$out"
-  '';
-
-  nativeBuildInputs = [
-    gnum4
-  ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  meta = {
-    description = "Load the NVIDIA kernel module and create NVIDIA character device files";
-    homepage = "https://github.com/NVIDIA/nvidia-modprobe";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.GaetanLepage ];
-    teams = [ lib.teams.cuda ];
-  };
-})
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index af9194f19700..d4ae99c4907f 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -45,6 +45,7 @@ rec {
     openSha256 = "sha256-zSUiGs3gZfi86agNlIcOMeLKa3xCzpwfVaIunoqRIAw=";
     settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
     persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
+    modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
   };
 
   new_feature = generic {
@@ -54,6 +55,7 @@ rec {
     openSha256 = "sha256-4HMf9lyCUU4FkpHyiUkk4cmiCSm/pu5eAccTSRz3AjY=";
     settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
     persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
+    modprobeSha256 = "sha256-ZAcooGeOaF3JQ4fzVG3SH7UE5skd/xzt/dGWEPuR4K4=";
   };
 
   beta = generic {
@@ -63,6 +65,7 @@ rec {
     openSha256 = "sha256-zkNIsepBEgDwlw0GvSB0CoZk3Zozsv6peqprs62U3rU=";
     settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
     persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
+    modprobeSha256 = "sha256-DDeSu6R1JsUux77LfsrAVBTwW6MPu6P1v8W4o2VCN2g=";
   };
 
   # Vulkan developer beta driver
@@ -71,11 +74,13 @@ rec {
     version = "621.73.04";
     persistencedVersion = "620.85.02";
     settingsVersion = "620.85.02";
+    modprobeVersion = "620.85.02";
     sha256_64bit = "sha256-yfRVd5Oqh25vrM1PkwgeLA9IXLCBrDcIeC4lZx6ODk0=";
     sha256_aarch64 = "sha256-KGlr79FmA2XN/9qhL8oqA9P23CujoyFRDeVfqLTQlHE=";
     openSha256 = "sha256-PwGi2ShnK6PKMuHyB7DbCRfr16JJR9uz18D7zyhZDCA=";
     settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
     persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
+    modprobeSha256 = "sha256-RgiTZbB9YJDztAMEOS7EDLg6uoEZPHWgaC2Q2txuTkA=";
     url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
   };
 
@@ -87,6 +92,7 @@ rec {
     url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
     sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
     persistencedSha256 = "sha256-wsNeuw7IaY6Qc/i/AzT/4N82lPjkwfrhxidKWUtcwW8=";
+    modprobeSha256 = "sha256-Vtp5FDDmzbwtDe11O0w/S8Mptpp8Li21/gBfJzfE0/g=";
     fabricmanagerSha256 = "sha256-f/AQ8HrgoqBQyXNrXA/UaI4OMQ9QcjjYWIhr1/5uM74=";
     openSha256 = "sha256-uGQQkQf1oKkGhOXgJ3IzQX1NkB7cGFcnl0HWuqeN8d4=";
     useSettings = false;
@@ -99,6 +105,7 @@ rec {
     url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
     sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
     persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
+    modprobeSha256 = "sha256-75K0+mHQyc+ScZSoBjeK76IcvJUS8sPJ/M7OoUoZfxY=";
     fabricmanagerSha256 = "sha256-vPpghqaneD4EpmU5MYVVgyVyXLmRfS/scHwuLvr1rQQ=";
     openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
     useSettings = false;
@@ -111,6 +118,7 @@ rec {
     url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
     sha256_64bit = "sha256-AlaGfggsr5PXsl+nyOabMWBiqcbHLG4ij617I4xvoX0=";
     persistencedSha256 = "sha256-x4K0Gp89LdL5YJhAI0AydMRxl6fyBylEnj+nokoBrK8=";
+    modprobeSha256 = "sha256-Sk5ogsasf6DBz0j54dhlqZp7p8swnNnvITkdIudc69k=";
     fabricmanagerSha256 = "sha256-jSTKzeRVTUcYma1Cb0ajSdXKCi6KzUXCp2OByPSWSR4=";
     openSha256 = "sha256-bwJQUj7eEM7XMji1bjS8T1Uw3qJtSE+fzZCtBKyHPH0=";
     useSettings = false;
@@ -130,6 +138,7 @@ rec {
     openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
     settingsSha256 = "sha256-j7ENxh4VYIirMJSVVs2ei+NQULW5an8s4VQEwhVAqhc=";
     persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
+    modprobeSha256 = "sha256-75K0+mHQyc+ScZSoBjeK76IcvJUS8sPJ/M7OoUoZfxY=";
   };
 
   # Last one without the bug reported here:
@@ -141,6 +150,7 @@ rec {
     openSha256 = "sha256-cepwckGQ7L+HV5B+1vROQfGQKzVeGM0/i6exSnuy2do=";
     settingsSha256 = "sha256-hN4IWAD/M+th7brbzdBtgOQ2P1QUVrrWITgVGiuCxWw=";
     persistencedSha256 = "sha256-q061VN6om3UzbpWD7+tJJVgU/e2YCJF4IgEv53qx9ZA=";
+    modprobeSha256 = "sha256-4GYNBKQthFpV3BnFQkUTkElcemssyV0oKGzDzHbSWW0=";
   };
 
   # Last one supporting Kepler architecture
@@ -160,6 +170,7 @@ rec {
       sha256_aarch64 = "sha256-e+QvE+S3Fv3JRqC9ZyxTSiCu8gJdZXSz10gF/EN6DY0=";
       settingsSha256 = "sha256-kftQ4JB0iSlE8r/Ze/+UMnwLzn0nfQtqYXBj+t6Aguk=";
       persistencedSha256 = "sha256-iYoSib9VEdwjOPBP1+Hx5wCIMhW8q8cCHu9PULWfnyQ=";
+      modprobeSha256 = "sha256-x2bMn0Hjb8axAdqhjODFvKR875DhP7R3OiwxI3FVy1M=";
 
       patches = map (patch: "${aurPatches}/patches/${patch}") [
         "0001-Fix-conftest-to-ignore-implicit-function-declaration.patch"
@@ -202,6 +213,7 @@ rec {
       sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
       settingsSha256 = "sha256-uJZO4ak/w/yeTQ9QdXJSiaURDLkevlI81de0q4PpFpw=";
       persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
+      modprobeSha256 = "sha256-RxFTC1Nc8f6Gzlvllsa4QGwNurfOocvC4QC4gPYO3lY=";
 
       patches = map (patch: "${aurPatches}/${patch}") [
         "kernel-4.16+-memory-encryption.patch"
@@ -271,6 +283,7 @@ rec {
       sha256_64bit = "06xp6c0sa7v1b82gf0pq0i5p0vdhmm3v964v0ypw36y0nzqx8wf6";
       settingsSha256 = "0zm29jcf0mp1nykcravnzb5isypm8l8mg2gpsvwxipb7nk1ivy34";
       persistencedSha256 = "1ax4xn3nmxg1y6immq933cqzw6cj04x93saiasdc0kjlv0pvvnkn";
+      modprobeSha256 = "sha256-aEVCKYliPCk8SJybZ/wcgU8bppmx7tlAUuOaAQqJgeQ=";
       useGLVND = false;
 
       broken = kernel.kernelAtLeast "6.19";
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 03898db04b12..77389ab8047d 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -11,6 +11,10 @@
   persistencedVersion ? null,
   fabricmanagerSha256 ? null,
   fabricmanagerVersion ? null,
+  # Every branch of `nvidiaPackages` carries nvidia-modprobe; the NixOS module
+  # needs it for its udev rules, so it is not optional.
+  modprobeSha256,
+  modprobeVersion ? null,
   useGLVND ? true,
   useProfiles ? true,
   preferGtk2 ? false,
@@ -324,11 +328,18 @@ stdenv.mkDerivation (finalAttrs: {
           ) fabricmanagerSha256
         else
           { };
+      modprobe = callPackage ./modprobe.nix {
+        inherit fetchFromGithubOrNvidia;
+        hash = modprobeSha256;
+        version = if modprobeVersion != null then modprobeVersion else finalAttrs.version;
+        nvidia_x11 = finalAttrs.finalPackage;
+      };
       settingsVersion = if settingsVersion != null then settingsVersion else finalAttrs.version;
       persistencedVersion =
         if persistencedVersion != null then persistencedVersion else finalAttrs.version;
       fabricmanagerVersion =
         if fabricmanagerVersion != null then fabricmanagerVersion else finalAttrs.version;
+      modprobeVersion = if modprobeVersion != null then modprobeVersion else finalAttrs.version;
       compressFirmware = false;
       ibtSupport = ibtSupport || (lib.versionAtLeast version "530");
     }
diff --git a/pkgs/os-specific/linux/nvidia-x11/modprobe.nix b/pkgs/os-specific/linux/nvidia-x11/modprobe.nix
new file mode 100644
index 000000000000..f8f84dd75588
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/modprobe.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGithubOrNvidia,
+  fetchpatch,
+  gnum4,
+  nvidia_x11,
+  version,
+  hash,
+  versionCheckHook,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nvidia-modprobe";
+  inherit version;
+
+  src = fetchFromGithubOrNvidia {
+    owner = "NVIDIA";
+    repo = "nvidia-modprobe";
+    tag = finalAttrs.version;
+    inherit hash;
+  };
+
+  # Another process can create the device node between the stat and the mknod, so
+  # accept an existing node of the right type and number instead of failing. One
+  # patch covers every branch: this code is unchanged from the oldest tag to the
+  # newest.
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/ooonea/nvidia-modprobe/commit/450f0c15ad9229fe5f4d3f80ae4d95e42d9c038e.patch";
+      hash = "sha256-SKJqt2MJDQxzRnfGcgB9oJHyt6Rwrm4hLh9zgIPEv/0=";
+    })
+  ];
+
+  nativeBuildInputs = [ gnum4 ];
+
+  # `nvidia-modprobe --version` prints the built source's version, catching a stale hash
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postPatch = ''
+    substituteInPlace utils.mk --replace-fail "/usr/local" "$out"
+  '';
+
+  meta = {
+    description = "Load the NVIDIA kernel module and create NVIDIA character device files";
+    homepage = "https://github.com/NVIDIA/nvidia-modprobe";
+    license = lib.licenses.gpl2;
+    platforms = nvidia_x11.meta.platforms;
+    maintainers = [ lib.maintainers.GaetanLepage ];
+    teams = [ lib.teams.cuda ];
+    mainProgram = "nvidia-modprobe";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d8acf3b0ae2..4841b922b1a7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2098,6 +2098,7 @@ mapAliases {
   numix-sx-gtk-theme = throw "'numix-sx-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
   nuXmv = warnAlias "'nuXmv' has been renamed to 'nuxmv'" nuxmv; # Added 2026-02-08
+  nvidia-modprobe = warnAlias "'nvidia-modprobe' has been moved to 'linuxPackages.nvidiaPackages.<driver>.modprobe'" self.linuxPackages.nvidiaPackages.latest.modprobe; # Added 2026-10-03
   nvtopPackages.amd = warnAlias "'nvtopPackages.amd' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
   nvtopPackages.apple = warnAlias "'nvtopPackages.apple' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
   nvtopPackages.enflame = warnAlias "'nvtopPackages.enflame' has been replaced by 'nvtop', which supports all GPU families" nvtop; # Added 2026-11-26
