From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] optee-os: add platforms introduced in 4.11.0
Date: Mon, 14 Dec 2026 00:27:38 +0000
Message-ID: <602133.patch.c9c3679fc7c0@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/c9c3679fc7c06f9a3ab3267a3ef06af084ced3e1
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/misc/optee-os/default.nix                | 238 +++++++++++++++++-
 pkgs/misc/optee-os/rd1ae-max-pe-per-cpu.patch |  10 +
 pkgs/top-level/all-packages.nix               |  28 +++
 3 files changed, 263 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/misc/optee-os/rd1ae-max-pe-per-cpu.patch

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index fdf207fe8948..98695e080a7d 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -1,9 +1,11 @@
 {
+  cmake,
   dtc,
   fetchFromGitHub,
   lib,
   nukeReferences,
   pkgsBuildBuild,
+  scp-firmware-source,
   stdenv,
 }:
 
@@ -24,18 +26,44 @@ let
       platform,
       extraMakeFlags ? [ ],
       extraMeta ? { },
+      filesToInstall ? null,
       ...
     }@args:
 
     let
-      inherit (stdenv.hostPlatform) is32bit is64bit;
+      inherit (stdenv.hostPlatform)
+        is64bit
+        isAarch32
+        isAarch64
+        isRiscV
+        ;
 
       taTarget =
         {
           "arm" = "ta_arm32";
-          "arm64" = "ta_arm64";
+          "aarch64" = "ta_arm64";
+          "riscv32" = "ta_rv32";
+          "riscv64" = "ta_rv64";
         }
-        .${stdenv.hostPlatform.linuxArch};
+        .${stdenv.hostPlatform.qemuArch};
+
+      coreFiles =
+        if filesToInstall != null then
+          filesToInstall
+        else if isRiscV then
+          [
+            "tee.elf"
+            "tee.bin"
+          ]
+        else
+          [
+            "tee.elf"
+            "tee-pageable_v2.bin"
+            "tee.bin"
+            "tee-header_v2.bin"
+            "tee-pager_v2.bin"
+            "tee-raw.bin"
+          ];
     in
     stdenv.mkDerivation (
       {
@@ -59,9 +87,12 @@ let
 
         enableParallelBuilding = true;
 
+        dontUseCmakeConfigure = true;
+
         depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
 
         nativeBuildInputs = [
+          cmake
           dtc
           nukeReferences
           (pkgsBuildBuild.python3.withPackages (
@@ -77,11 +108,15 @@ let
           "PLATFORM=${platform}"
           "CFG_USER_TA_TARGETS=${taTarget}"
         ]
-        ++ (lib.optionals is32bit [
+        ++ (lib.optionals isRiscV [
+          "ARCH=riscv"
+          "CROSS_COMPILE${if is64bit then "64" else "32"}=${stdenv.cc.targetPrefix}"
+        ])
+        ++ (lib.optionals isAarch32 [
           "CFG_ARM32_core=y"
           "CROSS_COMPILE32=${stdenv.cc.targetPrefix}"
         ])
-        ++ (lib.optionals is64bit [
+        ++ (lib.optionals isAarch64 [
           "CFG_ARM64_core=y"
           "CROSS_COMPILE64=${stdenv.cc.targetPrefix}"
         ])
@@ -91,7 +126,7 @@ let
           runHook preInstall
 
           mkdir -p $out
-          cp out/core/{tee.elf,tee-pageable_v2.bin,tee.bin,tee-header_v2.bin,tee-pager_v2.bin,tee-raw.bin} $out
+          cp ${lib.concatMapStringsSep " " (file: "out/core/${file}") coreFiles} $out
           nuke-refs $out/*
 
           cp -r out/export-${taTarget} $devkit
@@ -109,7 +144,7 @@ let
         outputLib = "devkit";
 
         meta = {
-          description = "Trusted Execution Environment for ARM";
+          description = "Trusted Execution Environment";
           homepage = "https://github.com/OP-TEE/optee_os";
           changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
           license = lib.licenses.bsd2;
@@ -120,28 +155,156 @@ let
         }
         // extraMeta;
       }
-      // removeAttrs args [ "extraMeta" ]
+      // removeAttrs args [
+        "extraMeta"
+        "filesToInstall"
+      ]
     )
   );
 in
 {
   inherit buildOptee;
 
+  opteeAllwinnerA133 = buildOptee {
+    platform = "sunxi";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=sun50i_a133" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeAllwinnerA64 = buildOptee {
+    platform = "sunxi";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=sun50i_a64" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeAltera = buildOptee {
+    platform = "altera";
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeAutomotiveRd1ae = buildOptee {
+    platform = "automotive_rd";
+    patches = [ ./rd1ae-max-pe-per-cpu.patch ];
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rd1ae" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeAutomotiveRdAspen = buildOptee {
+    platform = "automotive_rd";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rdaspen" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeCva6Cv64a6Genesys2 = buildOptee {
+    platform = "cva6";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=cv64a6_genesys_2" ];
+    extraMeta.platforms = [ "riscv64-linux" ];
+  };
+
+  opteeImxMx943evk = buildOptee {
+    platform = "imx";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=mx943evk" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeImxMx952evk = buildOptee {
+    platform = "imx";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=mx952evk" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeMediatekMt7981 = buildOptee {
+    platform = "mediatek";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=mt7981" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeMediatekMt7986 = buildOptee {
+    platform = "mediatek";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=mt7986" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeMediatekMt7987 = buildOptee {
+    platform = "mediatek";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=mt7987" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomCacao = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=cacao" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomIpq52xx = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=ipq52xx" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomIpq96xx = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=ipq96xx" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomKodiak = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=kodiak" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomLemans = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=lemans" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomMonaco = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=monaco" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomNord = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=nord" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQcomShikra = buildOptee {
+    platform = "qcom";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=shikra" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeQemuAarch64 = buildOptee {
+    platform = "vexpress";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_armv8a" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
   opteeQemuArm = buildOptee {
     platform = "vexpress";
     extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_virt" ];
     extraMeta.platforms = [ "armv7l-linux" ];
   };
 
-  opteeQemuAarch64 = buildOptee {
+  opteeQemuSbsa = buildOptee {
     platform = "vexpress";
-    extraMakeFlags = [ "PLATFORM_FLAVOR=qemu_armv8a" ];
+    extraMakeFlags = [
+      "PLATFORM_FLAVOR=qemu_sbsa"
+      "CFG_CORE_SEL1_SPMC=y"
+      "CFG_TZDRAM_START=0x20002000"
+      "CFG_TZDRAM_SIZE=0x1fbcf000"
+    ];
     extraMeta.platforms = [ "aarch64-linux" ];
   };
 
-  opteeAllwinnerA64 = buildOptee {
-    platform = "sunxi";
-    extraMakeFlags = [ "PLATFORM_FLAVOR=sun50i_a64" ];
+  opteeRcarGen5X5H = buildOptee {
+    platform = "rcar_gen5";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=X5H" ];
     extraMeta.platforms = [ "aarch64-linux" ];
   };
 
@@ -151,9 +314,58 @@ in
     extraMeta.platforms = [ "aarch64-linux" ];
   };
 
+  opteeRockchipRK3506 = buildOptee {
+    platform = "rockchip";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rk3506" ];
+    extraMeta.platforms = [ "armv7l-linux" ];
+  };
+
+  opteeRockchipRK3576 = buildOptee {
+    platform = "rockchip";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rk3576" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
   opteeRockchipRK3588 = buildOptee {
     platform = "rockchip";
     extraMakeFlags = [ "PLATFORM_FLAVOR=rk3588" ];
     extraMeta.platforms = [ "aarch64-linux" ];
   };
+
+  opteeRockchipRV1106 = buildOptee {
+    platform = "rockchip";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=rv1106" ];
+    extraMeta.platforms = [ "armv7l-linux" ];
+  };
+
+  opteeRpi4 = buildOptee {
+    platform = "rpi4";
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeRpi5 = buildOptee {
+    platform = "rpi5";
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeStm32mp2_235F_DK = buildOptee {
+    platform = "stm32mp2";
+    extraMakeFlags = [
+      "PLATFORM_FLAVOR=235F_DK"
+      "CFG_SCP_FIRMWARE=${scp-firmware-source}/source"
+    ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeTegraT234 = buildOptee {
+    platform = "tegra";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=t234" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
+
+  opteeTegraT264 = buildOptee {
+    platform = "tegra";
+    extraMakeFlags = [ "PLATFORM_FLAVOR=t264" ];
+    extraMeta.platforms = [ "aarch64-linux" ];
+  };
 }
diff --git a/pkgs/misc/optee-os/rd1ae-max-pe-per-cpu.patch b/pkgs/misc/optee-os/rd1ae-max-pe-per-cpu.patch
new file mode 100644
index 000000000000..f1e60ef323e2
--- /dev/null
+++ b/pkgs/misc/optee-os/rd1ae-max-pe-per-cpu.patch
@@ -0,0 +1,10 @@
+--- a/core/arch/arm/plat-automotive_rd/platform_config.h
++++ b/core/arch/arm/plat-automotive_rd/platform_config.h
+@@ -61,6 +61,7 @@
+  /* RD-1 AE topology related constants */
+ #define RD1AE_MAX_CPUS_PER_CLUSTER	U(1)
+ #define RD1AE_MAX_CLUSTERS_PER_CHIP	U(16)
++#define RD1AE_MAX_PE_PER_CPU		U(1)
+ 
+ #else
+ #error "Unknown platform flavor"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed611ebcb855..528941e0d92a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4746,11 +4746,39 @@ with pkgs;
 
   inherit (callPackage ../misc/optee-os { })
     buildOptee
+    opteeAllwinnerA133
     opteeAllwinnerA64
+    opteeAltera
+    opteeAutomotiveRd1ae
+    opteeAutomotiveRdAspen
+    opteeCva6Cv64a6Genesys2
+    opteeImxMx943evk
+    opteeImxMx952evk
+    opteeMediatekMt7981
+    opteeMediatekMt7986
+    opteeMediatekMt7987
+    opteeQcomCacao
+    opteeQcomIpq52xx
+    opteeQcomIpq96xx
+    opteeQcomKodiak
+    opteeQcomLemans
+    opteeQcomMonaco
+    opteeQcomNord
+    opteeQcomShikra
     opteeQemuAarch64
     opteeQemuArm
+    opteeQemuSbsa
+    opteeRcarGen5X5H
     opteeRockchipRK3399
+    opteeRockchipRK3506
+    opteeRockchipRK3576
     opteeRockchipRK3588
+    opteeRockchipRV1106
+    opteeRpi4
+    opteeRpi5
+    opteeStm32mp2_235F_DK
+    opteeTegraT234
+    opteeTegraT264
     ;
 
   patchelf = callPackage ../development/tools/misc/patchelf { };
