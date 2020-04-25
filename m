From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-rock64: kernel for Rock64 and RockPro64 systems
Date: Sat, 25 Apr 2020 14:41:59 +0000
Message-ID: <86007.patch.40a47a278dc8@nixpkgs.nixlore.dev>
In-Reply-To: <86007@nixpkgs.nixlore.dev>
References: <86007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86007/commits/40a47a278dc883e81ec088240d5c0c51aa0c6bbe
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from https://github.com/ayufan-rock64/linux-kernel/
---
 .../os-specific/linux/kernel/linux-rock64.nix | 25 +++++++++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix     |  6 +++++
 .../linux/kernel/toolchain-compat.patch       | 13 ++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++++
 4 files changed, 49 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-rock64.nix
 create mode 100644 pkgs/os-specific/linux/kernel/toolchain-compat.patch

diff --git a/pkgs/os-specific/linux/kernel/linux-rock64.nix b/pkgs/os-specific/linux/kernel/linux-rock64.nix
new file mode 100644
index 000000000000..040ea107e282
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-rock64.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, modDirVersionArg ? null, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  version = "4.4.202";
+
+  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
+  modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
+
+  # branchVersion needs to be x.y
+  extraMeta.branch = versions.majorMinor version;
+
+  src = fetchFromGitHub {
+    owner = "ayufan-rock64";
+    repo = "linux-kernel";
+    rev = "4.4.202-1237-rockchip-ayufan";
+    sha256 = "1qcw7h8kkj6kv8vzfrnhih0854h1iss65grjc8p8npff1397l48m";
+  };
+
+  defconfig = "rockchip_linux_defconfig";
+
+  autoModules = false;
+
+} // (args.argsOverride or {}))
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 1c4af8c32a6f..bde93adda7ef 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -92,4 +92,10 @@
     name = "mac_nvme_t2";
     patch = ./mac-nvme-t2.patch;
   };
+
+  toolchain_compat = rec {
+    name = "toolchain_compat";
+    patch = ./toolchain-compat.patch;
+  };
+
 }
diff --git a/pkgs/os-specific/linux/kernel/toolchain-compat.patch b/pkgs/os-specific/linux/kernel/toolchain-compat.patch
new file mode 100644
index 000000000000..8d2c540da976
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/toolchain-compat.patch
@@ -0,0 +1,13 @@
+diff --git a/arch/arm64/crypto/Makefile b/arch/arm64/crypto/Makefile
+index abb79b3cfcfe..a0f8d8f9e88a 100644
+--- a/arch/arm64/crypto/Makefile
++++ b/arch/arm64/crypto/Makefile
+@@ -36,7 +36,7 @@ CFLAGS_aes-glue-ce.o	:= -DUSE_V8_CRYPTO_EXTENSIONS
+
+ obj-$(CONFIG_CRYPTO_CRC32_ARM64) += crc32-arm64.o
+
+-CFLAGS_crc32-arm64.o	:= -mcpu=generic+crc
++CFLAGS_crc32-arm64.o	:= -march=armv8-a+crc
+
+ $(obj)/aes-glue-%.o: $(src)/aes-glue.c FORCE
+ 	$(call if_changed_rule,cc_o_c)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a5ac3065d80..782bf293ef4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16692,6 +16692,10 @@ in
     kernelPatches = linux_4_19.kernelPatches;
   };
 
+  linux_rock64 = callPackage ../os-specific/linux/kernel/linux-rock64.nix {
+    kernelPatches = linux_4_4.kernelPatches ++ [ kernelPatches.toolchain_compat ];
+  };
+
   linux_rpi1 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
     kernelPatches = with kernelPatches; [
       bridge_stp_helper
@@ -17000,6 +17004,7 @@ in
 
   # Build the kernel modules for the some of the kernels.
   linuxPackages_mptcp = linuxPackagesFor pkgs.linux_mptcp;
+  linuxPackages_rock64 = linuxPackagesFor pkgs.linux_rock64;
   linuxPackages_rpi1 = linuxPackagesFor pkgs.linux_rpi1;
   linuxPackages_rpi2 = linuxPackagesFor pkgs.linux_rpi2;
   linuxPackages_rpi3 = linuxPackagesFor pkgs.linux_rpi3;
