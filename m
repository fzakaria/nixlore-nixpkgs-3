From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nullfs: install module through modules_install
Date: Sun, 20 Dec 2026 03:36:29 +0000
Message-ID: <604925.patch.82cbb9c08b37@nixpkgs.nixlore.dev>
In-Reply-To: <604925@nixpkgs.nixlore.dev>
References: <604925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604925/commits/82cbb9c08b373b1db9a05b5f9864b96c6c67e8ad
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Before PR

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── kernel
                └── fs
                    └── nullfsvfs
                        └── nullfsvfs.ko
```

- After PR

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── fs
                    └── nullfsvfs
                        ├── nullfsvfs.ko.cer
                        └── nullfsvfs.ko.xz
```
---
 pkgs/os-specific/linux/nullfsvfs/default.nix | 23 ++++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/nullfsvfs/default.nix b/pkgs/os-specific/linux/nullfsvfs/default.nix
index 421ceb74603e..420131dcb1cc 100644
--- a/pkgs/os-specific/linux/nullfsvfs/default.nix
+++ b/pkgs/os-specific/linux/nullfsvfs/default.nix
@@ -5,6 +5,10 @@
   kernel,
   kernelModuleMakeFlags,
 }:
+
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nullfsvfs";
   version = "0.28";
@@ -23,7 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KVER=${kernel.modDirVersion}"
+    "KDIR=${KDIR}"
+    "KSRC=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/fs/nullfsvfs"
   ];
 
   prePatch = ''
@@ -31,12 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "/lib/modules/\$(shell uname -r)/build" "\$(KSRC)"
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfsvfs/"
-    install -p -m 644 nullfsvfs.ko $out/lib/modules/${kernel.modDirVersion}/kernel/fs/nullfsvfs/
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
     broken = kernel.kernelAtLeast "7.4";
