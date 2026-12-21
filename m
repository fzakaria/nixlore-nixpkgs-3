From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tsme-test: install module through modules_install
Date: Mon, 21 Dec 2026 06:36:30 +0000
Message-ID: <605360.patch.5070989df65f@nixpkgs.nixlore.dev>
In-Reply-To: <605360@nixpkgs.nixlore.dev>
References: <605360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605360/commits/5070989df65f911d2d50ba24b354dfb2d5453ebc
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR:

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── extra
                └── tsme-test.ko
```

- after PR:

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── extra
                ├── tsme-test.ko.cer
                └── tsme-test.ko.xz
```
---
 pkgs/os-specific/linux/tsme-test/default.nix | 23 +++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/tsme-test/default.nix b/pkgs/os-specific/linux/tsme-test/default.nix
index e0ad7f4bc61e..6d99ec8fe645 100644
--- a/pkgs/os-specific/linux/tsme-test/default.nix
+++ b/pkgs/os-specific/linux/tsme-test/default.nix
@@ -6,7 +6,10 @@
   kernelModuleMakeFlags,
 }:
 
-stdenv.mkDerivation {
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "tsme-test";
   version = "${kernel.version}-unstable-2026-02-09";
 
@@ -31,14 +34,18 @@ stdenv.mkDerivation {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_DIR=extra"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 -t $out/lib/modules/${kernel.modDirVersion}/extra tsme-test.ko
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
     description = "Kernel driver to test the status of AMD TSME (Transparent Secure Memory Encryption)";
@@ -47,4 +54,4 @@ stdenv.mkDerivation {
     platforms = [ "x86_64-linux" ];
     homepage = "https://github.com/AMDESE/mem-encryption-tests";
   };
-}
+})
