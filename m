From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA
Date: Sun, 04 Oct 2026 15:02:12 +0000
Message-ID: <570177.patch.b21d4278ed61@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177/commits/b21d4278ed617f53fde8bfd88ee72d3e4737a4b0
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004150212.HqdDotuZiRrd8l6z6ynxmekjSUvB9B1h4PnLSLOKkTI@z>

Serve the open-gpu-kernel-modules source through fetchFromGithubOrNvidia, with
the NVIDIA-hosted NVIDIA-kernel-module-source tarball as an additional URL and
the files that differ between the two archives stripped, so one hash covers
both. curl no longer retries 4xx responses, so the fallback URL is tried
immediately. Every branch that ships open module sources fetches them through
it now, and its openSha256 is updated.

Assisted-by: omp:DeepSeek V4.1 Flash
---
 .../manual/release-notes/rl-2705.section.md    | 15 +++++++++++++++
 pkgs/os-specific/linux/nvidia-x11/default.nix  | 18 +++++++++---------
 pkgs/os-specific/linux/nvidia-x11/generic.nix  | 18 +++++++++++++-----
 .../linux/nvidia-x11/kernel-modules.nix        |  8 ++++++--
 .../linux/nvidia-x11/persistenced.nix          |  2 +-
 pkgs/os-specific/linux/nvidia-x11/settings.nix |  2 +-
 6 files changed, 45 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..8b958524c9cf 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -30,6 +30,21 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- The open kernel module sources are fetched through `fetchFromGithubOrNvidia`
+  now, which removes `.github` and `CHANGELOG.md` after the fetch. A custom
+  `openSha256` has to be recomputed; a hash prefetched from the GitHub archive
+  no longer matches.
+
+  ```diff
+    hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
+      version = "595.104.02";
+      sha256_64bit = "...";
+  -   openSha256 = "...";
+  +   openSha256 = "...";
+      ...
+    };
+  ```
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 5785de3c593d..af9194f19700 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -42,7 +42,7 @@ rec {
     version = "620.85.02";
     sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
     sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
-    openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";
+    openSha256 = "sha256-zSUiGs3gZfi86agNlIcOMeLKa3xCzpwfVaIunoqRIAw=";
     settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
     persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
   };
@@ -51,7 +51,7 @@ rec {
     version = "615.78.08";
     sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
     sha256_aarch64 = "sha256-UHYBE1AYHoGgMfD9AS/jX+S+N8eCDWUft6qolK9Eejc=";
-    openSha256 = "sha256-HBINiOjL0ZJLIAJeNIBYHBnwgUXtNwPPtnFpAI1YwF4=";
+    openSha256 = "sha256-4HMf9lyCUU4FkpHyiUkk4cmiCSm/pu5eAccTSRz3AjY=";
     settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
     persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
   };
@@ -60,7 +60,7 @@ rec {
     version = "595.45.04";
     sha256_64bit = "sha256-zUllSSRsuio7dSkcbBTuxF+dN12d6jEPE0WgGvVOj14=";
     sha256_aarch64 = "sha256-jl6lQWsgF6ya22sAhYPpERJ9r+wjnWzbGnINDpUMzsk=";
-    openSha256 = "sha256-uqNfImwTKhK8gncUdP1TPp0D6Gog4MSeIJMZQiJWDoE=";
+    openSha256 = "sha256-zkNIsepBEgDwlw0GvSB0CoZk3Zozsv6peqprs62U3rU=";
     settingsSha256 = "sha256-Y45pryyM+6ZTJyRaRF3LMKaiIWxB5gF5gGEEcQVr9nA=";
     persistencedSha256 = "sha256-5FoeUaRRMBIPEWGy4Uo0Aho39KXmjzQsuAD9m/XkNpA=";
   };
@@ -73,7 +73,7 @@ rec {
     settingsVersion = "620.85.02";
     sha256_64bit = "sha256-yfRVd5Oqh25vrM1PkwgeLA9IXLCBrDcIeC4lZx6ODk0=";
     sha256_aarch64 = "sha256-KGlr79FmA2XN/9qhL8oqA9P23CujoyFRDeVfqLTQlHE=";
-    openSha256 = "sha256-sUZ09o6WxoZEsotp1Zda+pzkpFD1TdfcQ9j+jUQCJmU=";
+    openSha256 = "sha256-PwGi2ShnK6PKMuHyB7DbCRfr16JJR9uz18D7zyhZDCA=";
     settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
     persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
     url = "https://developer.nvidia.com/downloads/assets/gameworks/downloads/secure/Vulkan_Beta_Drivers/NVIDIA-Linux-${stdenv.hostPlatform.parsed.cpu.name}-${version}.run";
@@ -88,7 +88,7 @@ rec {
     sha256_64bit = "sha256-ueL4BpN4FDHMh/TNKRCeEz3Oy1ClDWto1LO/LWlr1ok=";
     persistencedSha256 = "sha256-wsNeuw7IaY6Qc/i/AzT/4N82lPjkwfrhxidKWUtcwW8=";
     fabricmanagerSha256 = "sha256-f/AQ8HrgoqBQyXNrXA/UaI4OMQ9QcjjYWIhr1/5uM74=";
-    openSha256 = "sha256-hECHfguzwduEfPo5pCDjWE/MjtRDhINVr4b1awFdP44=";
+    openSha256 = "sha256-uGQQkQf1oKkGhOXgJ3IzQX1NkB7cGFcnl0HWuqeN8d4=";
     useSettings = false;
     usePersistenced = true;
     useFabricmanager = true;
@@ -100,7 +100,7 @@ rec {
     sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
     persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
     fabricmanagerSha256 = "sha256-vPpghqaneD4EpmU5MYVVgyVyXLmRfS/scHwuLvr1rQQ=";
-    openSha256 = "sha256-vCC4RST8aILkEgmM9i29UEyLORLQ5eRvX2LgNypsO4U=";
+    openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
     useSettings = false;
     usePersistenced = true;
     useFabricmanager = true;
@@ -112,7 +112,7 @@ rec {
     sha256_64bit = "sha256-AlaGfggsr5PXsl+nyOabMWBiqcbHLG4ij617I4xvoX0=";
     persistencedSha256 = "sha256-x4K0Gp89LdL5YJhAI0AydMRxl6fyBylEnj+nokoBrK8=";
     fabricmanagerSha256 = "sha256-jSTKzeRVTUcYma1Cb0ajSdXKCi6KzUXCp2OByPSWSR4=";
-    openSha256 = "sha256-aTV5J4zmEgRCOavo6wLwh5efOZUG+YtoeIT/tnrC1Hg=";
+    openSha256 = "sha256-bwJQUj7eEM7XMji1bjS8T1Uw3qJtSE+fzZCtBKyHPH0=";
     useSettings = false;
     usePersistenced = true;
     useFabricmanager = true;
@@ -127,7 +127,7 @@ rec {
     version = "580.196.07";
     sha256_64bit = "sha256-CqsFGNtTz3PEEtx/MrvIUMqV6DnYkj0N5L/0LByRac4=";
     sha256_aarch64 = "sha256-W30jGaHlIoy0emfgdzOlq/thTNjUNQp1AhECI0PSfu0=";
-    openSha256 = "sha256-vCC4RST8aILkEgmM9i29UEyLORLQ5eRvX2LgNypsO4U=";
+    openSha256 = "sha256-wzv2hJKTHHzJgHVal3qnQeJChpcwgPb07+cMqX4rxi4=";
     settingsSha256 = "sha256-j7ENxh4VYIirMJSVVs2ei+NQULW5an8s4VQEwhVAqhc=";
     persistencedSha256 = "sha256-s7nI5BlnUwwPVoDjdete6B2wjDcoVgDd0UK9aZBrk00=";
   };
@@ -138,7 +138,7 @@ rec {
     version = "535.288.01";
     sha256_64bit = "sha256-8gwy/W7NH3BcbfJ5fAwIQlPs9/9I8sNH+Co5YZiC7OE=";
     sha256_aarch64 = "sha256-2d3RYzU+W4uS6mUvpCNCfoVcAJA/aerNwm7Xbg0YJBo=";
-    openSha256 = "sha256-kDM8jeHjcRCyhOs8AQk+ce3Qzf2cI5RGzzIraJrSmOE=";
+    openSha256 = "sha256-cepwckGQ7L+HV5B+1vROQfGQKzVeGM0/i6exSnuy2do=";
     settingsSha256 = "sha256-hN4IWAD/M+th7brbzdBtgOQ2P1QUVrrWITgVGiuCxWw=";
     persistencedSha256 = "sha256-q061VN6om3UzbpWD7+tJJVgU/e2YCJF4IgEv53qx9ZA=";
   };
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 4f33a254d03d..03898db04b12 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -41,6 +41,7 @@
   pkgsi686Linux,
   fetchurl,
   fetchzip,
+  fetchFromGitHub,
   which,
   libarchive,
   jq,
@@ -237,14 +238,18 @@ stdenv.mkDerivation (finalAttrs: {
         {
           owner,
           repo,
-          rev,
+          tag,
+          nvrepo ? repo,
+          nvext ? "bz2",
           ...
         }@args:
         let
           args' = removeAttrs args [
             "owner"
             "repo"
-            "rev"
+            "tag"
+            "nvrepo"
+            "nvext"
           ];
           baseUrl = "https://github.com/${owner}/${repo}";
         in
@@ -252,12 +257,14 @@ stdenv.mkDerivation (finalAttrs: {
           args'
           // {
             urls = [
-              "${baseUrl}/archive/${rev}.tar.gz"
-              "https://download.nvidia.com/XFree86/${repo}/${repo}-${rev}.tar.bz2"
+              "${baseUrl}/archive/${tag}.tar.gz"
+              "https://download.nvidia.com/XFree86/${nvrepo}/${nvrepo}-${tag}.tar.${nvext}"
             ];
             # github and nvidia use different compression algorithms,
             #  use an invalid file extension to force detection.
             extension = "tar.??";
+            # do not try to retry 4xx errors
+            curlOptsList = [ "--no-retry-all-errors" ];
           }
         );
     in
@@ -269,7 +276,7 @@ stdenv.mkDerivation (finalAttrs: {
             nvidia_x11 = finalAttrs.finalPackage;
             # build files already patched when building the main package, so no need to patch them again
             patches = [ ];
-            inherit broken;
+            inherit broken fetchFromGithubOrNvidia;
           }
         else
           { };
@@ -286,6 +293,7 @@ stdenv.mkDerivation (finalAttrs: {
             }) patches)
             ++ patchesOpen;
           broken = brokenOpen;
+          inherit fetchFromGithubOrNvidia;
         }
       ) openSha256;
       settings =
diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index 0d1e2be113cd..be6e02714acb 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGithubOrNvidia,
   kernel,
   kernelModuleMakeFlags,
   nvidia_x11,
@@ -20,11 +20,15 @@ stdenv.mkDerivation {
 
   src =
     if open then
-      fetchFromGitHub {
+      fetchFromGithubOrNvidia {
         owner = "NVIDIA";
         repo = "open-gpu-kernel-modules";
         tag = nvidia_x11.version;
+        nvrepo = "NVIDIA-kernel-module-source";
+        nvext = "xz";
         inherit hash;
+        # remove files that cause hash mismatches
+        postFetch = "rm -rf $out/.github $out/CHANGELOG.md";
       }
     else
       nvidia_x11.modsrc;
diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 4c9acba28c52..e0f22055f31c 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-persistenced";
-    rev = nvidia_x11.persistencedVersion;
+    tag = nvidia_x11.persistencedVersion;
     inherit sha256;
   };
 
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 9e552b3018ac..21d2a90af7d8 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -30,7 +30,7 @@ let
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-settings";
-    rev = nvidia_x11.settingsVersion;
+    tag = nvidia_x11.settingsVersion;
     inherit sha256;
   };
 
