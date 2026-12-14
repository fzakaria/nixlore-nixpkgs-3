From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] optee-os: add RISC-V support
Date: Mon, 14 Dec 2026 00:27:37 +0000
Message-ID: <602133.patch.ba9e78f4bb2d@nixpkgs.nixlore.dev>
In-Reply-To: <602133@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133/commits/ba9e78f4bb2df6f11ea28f0076ed8a4bb04f1939
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214002737.7VFIjWDvhPBOQlgqNeDT3JJROAXTXAQiYxHHx1mTO38@z>

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/misc/optee-os/default.nix  | 54 ++++++++++++++++++++++++++++-----
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 47 insertions(+), 8 deletions(-)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index 8861026da7b6..0585e783c755 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -25,18 +25,44 @@ let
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
@@ -78,11 +104,15 @@ let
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
@@ -92,7 +122,7 @@ let
           runHook preInstall
 
           mkdir -p $out
-          cp out/core/{tee.elf,tee-pageable_v2.bin,tee.bin,tee-header_v2.bin,tee-pager_v2.bin,tee-raw.bin} $out
+          cp ${lib.concatMapStringsSep " " (file: "out/core/${file}") coreFiles} $out
           nuke-refs $out/*
 
           cp -r out/export-${taTarget} $devkit
@@ -112,7 +142,7 @@ let
         passthru.updateScript = nix-update-script { };
 
         meta = {
-          description = "Trusted Execution Environment for ARM";
+          description = "Trusted Execution Environment";
           homepage = "https://github.com/OP-TEE/optee_os";
           changelog = "https://github.com/OP-TEE/optee_os/blob/${defaultVersion}/CHANGELOG.md";
           license = lib.licenses.bsd2;
@@ -124,7 +154,10 @@ let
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
@@ -143,6 +176,11 @@ in
     extraMeta.platforms = [ "aarch64-linux" ];
   };
 
+  opteeQemuRiscv64 = buildOptee {
+    platform = "virt";
+    extraMeta.platforms = [ "riscv64-linux" ];
+  };
+
   opteeAllwinnerA64 = buildOptee {
     platform = "sunxi";
     extraMakeFlags = [ "PLATFORM_FLAVOR=sun50i_a64" ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed611ebcb855..40964147f2c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4749,6 +4749,7 @@ with pkgs;
     opteeAllwinnerA64
     opteeQemuAarch64
     opteeQemuArm
+    opteeQemuRiscv64
     opteeRockchipRK3399
     opteeRockchipRK3588
     ;
