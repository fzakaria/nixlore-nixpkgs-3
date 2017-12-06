From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-4.11-kfd added.
Date: Wed, 06 Dec 2017 08:19:16 +0000
Message-ID: <32376.patch.c1c59294b0e4@nixpkgs.nixlore.dev>
In-Reply-To: <32376@nixpkgs.nixlore.dev>
References: <32376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32376/commits/c1c59294b0e4ff850a10361d53714101fd4a9b68
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix                  | 14 ++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix b/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
new file mode 100644
index 000000000000..270e5d5d4bcf
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
@@ -0,0 +1,16 @@
+{ stdenv, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
+
+let
+  ver = "4.11.0";
+  revision = "kfd-roc-1.6.x";
+in
+import ./generic.nix (args // rec {
+  version = "${ver}-${revision}";
+  extraMeta.branch = "4.11";
+
+  src = fetchgit {
+    url = "https://github.com/RadeonOpenCompute/ROCK-Kernel-Driver.git";
+    rev = "roc-1.6.x";
+    sha256 = "0fwnmba25ww5q4asfz3mqdmbrhfdfgid388701h4xy20pwpjndsy";
+  };
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbd8327121ff..b4cae98504c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12550,6 +12550,19 @@ with pkgs;
     ];
   };
 
+  linux_4_11_kfd = callPackage ../os-specific/linux/kernel/linux-4.11-kfd.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.cpu-cgroup-v2."4.9"
+        kernelPatches.modinst_arg_list_too_long
+      ]
+      ++ lib.optionals ((platform.kernelArch or null) == "mips")
+      [ kernelPatches.mips_fpureg_emu
+        kernelPatches.mips_fpu_sigill
+        kernelPatches.mips_ext3_n32
+      ];
+  };
+
   linux_4_4 = callPackage ../os-specific/linux/kernel/linux-4.4.nix {
     kernelPatches =
       [ kernelPatches.bridge_stp_helper
@@ -12803,6 +12816,7 @@ with pkgs;
   linuxPackages_rpi = linuxPackagesFor pkgs.linux_rpi;
   linuxPackages_4_4 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_4);
   linuxPackages_4_9 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_9);
+  linuxPackages_4_11_kfd = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_11_kfd);
   linuxPackages_4_13 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_13);
   linuxPackages_4_14 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_14);
   # Don't forget to update linuxPackages_latest!
