From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lkrg: install module through modules_install
Date: Sun, 20 Dec 2026 01:07:51 +0000
Message-ID: <604881.patch.a989aca00044@nixpkgs.nixlore.dev>
In-Reply-To: <604881@nixpkgs.nixlore.dev>
References: <604881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604881/commits/a989aca0004410da63d02ec62b05a7bb3c8107aa
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── extra
                └── lkrg.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── extra
                ├── lkrg.ko.cer
                └── lkrg.ko.xz
```
---
 pkgs/os-specific/linux/lkrg/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index d4f6ca01c4c8..33f00669db17 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -9,6 +9,7 @@ let
   isKernelRT =
     (kernel.structuredExtraConfig ? PREEMPT_RT)
     && (kernel.structuredExtraConfig.PREEMPT_RT == lib.kernel.yes);
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
 in
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
@@ -27,7 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KERNEL=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KERNEL=${KDIR}/build"
+    "P_KVER=${kernel.modDirVersion}"
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
   ];
 
   enableParallelBuilding = true;
@@ -37,11 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace "KERNEL := " "KERNEL ?= "
   '';
 
-  installPhase = ''
-    runHook preInstall
-    install -D lkrg.ko $out/lib/modules/${kernel.modDirVersion}/extra/lkrg.ko
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     description = "LKRG Linux Kernel module";
