From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_tegra: init
Date: Thu, 09 Nov 2017 20:09:35 +0000
Message-ID: <31452.patch.d254ac0a6715@nixpkgs.nixlore.dev>
In-Reply-To: <31452@nixpkgs.nixlore.dev>
References: <31452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31452/commits/d254ac0a6715dcb38f7b9d4bb3f9223d690291e2
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This tracks the kernel.org kernel for Nvidia's ARM-based Tegra SoCs
and dev boards. Tegra fixes and enhancements are often available here
long before they're merged into the mainline kernel.
---
 pkgs/os-specific/linux/kernel/linux-tegra.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix               | 12 ++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-tegra.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-tegra.nix b/pkgs/os-specific/linux/kernel/linux-tegra.nix
new file mode 100644
index 000000000000..fe94e349430d
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-tegra.nix
@@ -0,0 +1,16 @@
+{ stdenv, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
+
+import ./generic.nix (args // rec {
+  modDirVersion = "4.13.0-rc1";
+  version = "${modDirVersion}-linux-tegra";
+  extraMeta.branch = "4.13";
+
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git";
+    rev = "20e72aa386b007d96d1ce444ffc6152baf9dcb2f";
+    sha256 = "1xd0fr7hpfa9f7nfr06flbi74ilcf4lrsrgf5q5fnyv2ryzix14k";
+  };
+
+  extraMeta.hydraPlatforms = [];
+
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2eea98bb7c09..c4e6c3c6753b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12456,6 +12456,17 @@ with pkgs;
     ];
   };
 
+  linux_tegra = callPackage ../os-specific/linux/kernel/linux-tegra.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.p9_fixes
+        # See pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/README.md
+        # when adding a new linux version
+        kernelPatches.cpu-cgroup-v2."4.11"
+        kernelPatches.modinst_arg_list_too_long
+      ];
+  };
+
   linux_4_4 = callPackage ../os-specific/linux/kernel/linux-4.4.nix {
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
@@ -12693,6 +12704,7 @@ with pkgs;
   linuxPackages_hardened_copperhead = linuxPackagesFor pkgs.linux_hardened_copperhead;
   linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
+  linuxPackages_tegra = linuxPackagesFor pkgs.linux_tegra;
   linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
   linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
   linuxPackages_4_13 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_13);
