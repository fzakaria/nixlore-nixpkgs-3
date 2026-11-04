From: "jack" <ksio2124@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ixgbe: init at 6.4.5
Date: Wed, 04 Nov 2026 21:25:12 +0000
Message-ID: <583326.patch.20feee6e9786@nixpkgs.nixlore.dev>
In-Reply-To: <583326@nixpkgs.nixlore.dev>
References: <583326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583326/commits/20feee6e97861823317683ba5e6c9bec29481fb4
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104212512.nwFOnG6qngadGBLkAWlcfVneJQs9NlUYrW-hG5oJdw4@z>

Package Intel’s out-of-tree physical-function driver alongside ixgbevf. Preserve split kernel output handling and leave module indexing and initramfs generation to NixOS. Mark Linux 7.3 and newer broken due to an incompatible devlink validation callback.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/ixgbe/default.nix | 62 ++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix         |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ixgbe/default.nix

diff --git a/pkgs/os-specific/linux/ixgbe/default.nix b/pkgs/os-specific/linux/ixgbe/default.nix
new file mode 100644
index 000000000000..56d6446c04f8
--- /dev/null
+++ b/pkgs/os-specific/linux/ixgbe/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+  kmod,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ixgbe";
+  version = "6.4.5";
+  name = "ixgbe-${finalAttrs.version}-${kernel.version}";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "ethernet-linux-ixgbe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZAPA4kdH4hDGHgMC5ohDpRylWqgUh4pWUUumVbWmUNg=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ which ];
+  hardeningDisable = [ "pic" ];
+
+  configurePhase = ''
+    runHook preConfigure
+    cd src
+    # common.mk uses src for its writable module directory, not the fetched source.
+    unset src
+    makeFlagsArray+=(
+      KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source
+      KOBJ=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+      INSTALL_MOD_PATH=$out
+      MANDIR=/share/man
+    )
+    substituteInPlace common.mk \
+      --replace-fail /sbin/depmod ${kmod}/bin/depmod \
+      --replace-fail /boot/System.map /not-exists
+    runHook postConfigure
+  '';
+
+  enableParallelBuilding = true;
+  # Leave depmod and initramfs updates to NixOS.
+  installTargets = [
+    "modules_install"
+    "mandocs_install"
+  ];
+
+  # NixOS generates indexes for the combined module tree, not each package.
+  postInstall = ''
+    rm -f $out/lib/modules/${kernel.modDirVersion}/modules.*
+  '';
+
+  meta = {
+    description = "Intel 10 Gigabit PCI Express network driver";
+    homepage = "https://github.com/intel/ethernet-linux-ixgbe";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    # ixgbe_devlink_minsrev_validate has an incompatible callback signature.
+    broken = lib.versionAtLeast kernel.version "7.3";
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index b875144364c1..5a899da936cc 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -338,6 +338,8 @@ in
 
         ivsc-driver = callPackage ../os-specific/linux/ivsc-driver { };
 
+        ixgbe = callPackage ../os-specific/linux/ixgbe { };
+
         ixgbevf = callPackage ../os-specific/linux/ixgbevf { };
 
         it87 = callPackage ../os-specific/linux/it87 { };
