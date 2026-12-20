From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hpuefi-mod: install module through modules_install
Date: Sun, 20 Dec 2026 05:47:41 +0000
Message-ID: <604948.patch.74d993bd2d4c@nixpkgs.nixlore.dev>
In-Reply-To: <604948@nixpkgs.nixlore.dev>
References: <604948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604948/commits/74d993bd2d4c85eba67e0bc5d7ffe315ed200ecc
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── kernel
                └── drivers
                    └── hpuefi
                        ├── hpuefi.ko
                        └── mkdevhpuefi
```

- after PR

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── kernel
                └── drivers
                    └── hpuefi
                        ├── hpuefi.ko.cer
                        ├── hpuefi.ko.xz
                        └── mkdevhpuefi
```
---
 pkgs/os-specific/linux/hpuefi-mod/default.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/hpuefi-mod/default.nix b/pkgs/os-specific/linux/hpuefi-mod/default.nix
index a2092b95f796..10881b9622cc 100644
--- a/pkgs/os-specific/linux/hpuefi-mod/default.nix
+++ b/pkgs/os-specific/linux/hpuefi-mod/default.nix
@@ -5,6 +5,10 @@
   kernelModuleMakeFlags,
   lib,
 }:
+
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hpuefi-mod";
   version = "3.05";
@@ -20,8 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KVERS=${kernel.modDirVersion}"
-    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KSRC=${KDIR}/build"
+    "INSTALL_MOD_DIR=kernel/drivers/hpuefi"
     "DESTDIR=$(out)"
+    "INSTALL_MOD_PATH=$(out)"
   ];
 
   unpackPhase = ''
@@ -39,6 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '&((p)->flags)' '(unsigned long *)&((p)->flags)'
   '';
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
+
+  postInstall = ''
+    install -Dm555 $(pwd)/mkdevhpuefi $out//lib/modules/${kernel.modDirVersion}/kernel/drivers/hpuefi
+  '';
+
   meta = {
     homepage = "https://ftp.hp.com/pub/caps-softpaq/cmit/linuxtools/HP_LinuxTools.html";
     description = "Kernel module for managing BIOS settings and updating BIOS firmware on supported HP computers";
