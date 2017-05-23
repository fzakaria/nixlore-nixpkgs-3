From: "Al Zohali" <zohl@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_samus_4_11: init at 4.11.1
Date: Tue, 23 May 2017 22:31:20 +0000
Message-ID: <26038.patch.53963b4f4d86@nixpkgs.nixlore.dev>
In-Reply-To: <26038@nixpkgs.nixlore.dev>
References: <26038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26038/commits/53963b4f4d86a5d74ac69009cd4d4aabe99489a0
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Amiantov <ab@fmap.me>
---
 .../linux/kernel/linux-samus-4.11.nix         | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 19 +++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-samus-4.11.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-samus-4.11.nix b/pkgs/os-specific/linux/kernel/linux-samus-4.11.nix
new file mode 100644
index 000000000000..f3abc48e753f
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-samus-4.11.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, perl, buildLinux, ncurses, ... } @ args:
+
+assert stdenv.is64bit;
+
+import ./generic.nix (args // rec {
+  version = "4.11.1";
+  extraMeta.branch = "4.11-2";
+
+  src =
+    let upstream = fetchFromGitHub {
+      owner = "raphael";
+      repo = "linux-samus";
+      rev = "v${extraMeta.branch}";
+      sha256 = "0b95mzadz8jd4pzizgdz6rkli1lh83kdc1zyrs44yin0xg9phxy4";
+    }; in "${upstream}/build/linux";
+
+  features.iwlwifi = true;
+  features.efiBootStub = true;
+  features.needsCifsUtils = true;
+  features.netfilterRPFilter = true;
+
+  extraMeta.hydraPlatforms = [];
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16b52fa6f675..8084112c3340 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11891,6 +11891,21 @@ with pkgs;
     ];
   };
 
+
+  linux_samus_4_11 = callPackage ../os-specific/linux/kernel/linux-samus-4.11.nix {
+    kernelPatches =
+      [ kernelPatches.bridge_stp_helper
+        kernelPatches.p9_fixes
+        # See pkgs/os-specific/linux/kernel/cpu-cgroup-v2-patches/README.md
+        # when adding a new linux version
+        kernelPatches.cpu-cgroup-v2."4.11"
+        kernelPatches.modinst_arg_list_too_long
+    ];
+  };
+
+  linux_samus_latest = linux_samus_4_11;
+
+
   linux_chromiumos_3_18 = callPackage ../os-specific/linux/kernel/linux-chromiumos-3.18.nix {
     kernelPatches = [ kernelPatches.chromiumos_Kconfig_fix_entries_3_18
                       kernelPatches.chromiumos_no_link_restrictions
@@ -12091,6 +12106,10 @@ with pkgs;
 
   linux_grsec_server_xen = linux_grsec_nixos;
 
+  # Samus kernels
+  linuxPackages_samus_4_11 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_samus_4_11);
+  linuxPackages_samus_latest = recurseIntoAttrs (linuxPackagesFor pkgs.linux_samus_latest);
+
   # ChromiumOS kernels
   linuxPackages_chromiumos_3_18 = recurseIntoAttrs (linuxPackagesFor pkgs.linux_chromiumos_3_18);
   linuxPackages_chromiumos_latest = recurseIntoAttrs (linuxPackagesFor pkgs.linux_chromiumos_latest);
