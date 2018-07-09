From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"
Date: Mon, 09 Jul 2018 15:33:14 +0000
Message-ID: <43257.patch.25a932ed2bf0@nixpkgs.nixlore.dev>
In-Reply-To: <43257@nixpkgs.nixlore.dev>
References: <43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43257/commits/25a932ed2bf034db31f67e3687c90d50bb175e9f
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts parts of commit 298e170b36b79f4c6b19816a7abbf8392a490840.
---
 .../linux/kernel/linux-testing-bcachefs.nix   | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 15 +++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
new file mode 100644
index 000000000000..5aae37418ce8
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -0,0 +1,22 @@
+{ stdenv, buildPackages, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
+
+buildLinux (args // rec {
+  version = "4.15.2018.02.09";
+  modDirVersion = "4.15.0";
+  extraMeta.branch = "master";
+  extraMeta.maintainers = [ stdenv.lib.maintainers.davidak ];
+
+  src = fetchgit {
+    url = "https://evilpiepirate.org/git/bcachefs.git";
+    rev = "4506cd5ead31209a6a646c2412cbc7be735ebda4";
+    sha256 = "0fcyf3y27k2lga5na4dhdyc47br840gkqynv8gix297pqxgidrib";
+  };
+
+  extraConfig = ''
+    BCACHEFS_FS m
+  '';
+
+  # Should the testing kernels ever be built on Hydra?
+  extraMeta.hydraPlatforms = [];
+
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 89ea04c5ae62..1cf5da1fb8ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13327,6 +13327,18 @@ with pkgs;
       ];
   };
 
+  linux_testing_bcachefs = callPackage ../os-specific/linux/kernel/linux-testing-bcachefs.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.modinst_arg_list_too_long
+      ]
+      ++ lib.optionals ((platform.kernelArch or null) == "mips")
+      [ kernelPatches.mips_fpureg_emu
+        kernelPatches.mips_fpu_sigill
+        kernelPatches.mips_ext3_n32
+      ];
+  };
+
   linux_riscv = callPackage ../os-specific/linux/kernel/linux-riscv.nix {
     kernelPatches = [
       kernelPatches.bridge_stp_helper
@@ -13530,6 +13542,9 @@ with pkgs;
     };
     in tinyLinuxPackages.kernel;
 
+  # Build a kernel with bcachefs module
+  linuxPackages_testing_bcachefs = recurseIntoAttrs (linuxPackagesFor pkgs.linux_testing_bcachefs);
+
   # Build a kernel for Xen dom0
   linuxPackages_xen_dom0 = recurseIntoAttrs (linuxPackagesFor (pkgs.linux.override { features.xen_dom0=true; }));
 
