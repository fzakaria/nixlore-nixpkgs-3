From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nxp-pn5xx: install module through modules_install
Date: Mon, 21 Dec 2026 05:24:23 +0000
Message-ID: <605346.patch.2cb9cdde9eac@nixpkgs.nixlore.dev>
In-Reply-To: <605346@nixpkgs.nixlore.dev>
References: <605346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605346/commits/2cb9cdde9eac3849ffa63613cae10bfd30b80acb
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR:

```text
./result
├── etc
│   └── udev
│       └── rules.d
│           └── 99-nxp-pn5xx.rules
└── lib
    └── modules
        └── 6.18.70
            └── kernel
                └── drivers
                    └── nfc
                        └── pn5xx_i2c.ko
```

- after PR:

```text
./result
├── etc
│   └── udev
│       └── rules.d
│           └── 99-nxp-pn5xx.rules
└── lib
    └── modules
        └── 6.18.70
            └── kernel
                └── drivers
                    └── nfc
                        ├── pn5xx_i2c.ko.cer
                        └── pn5xx_i2c.ko.xz
```
---
 pkgs/os-specific/linux/nxp-pn5xx/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
index db9eaf0111b8..dad0a65b6134 100644
--- a/pkgs/os-specific/linux/nxp-pn5xx/default.nix
+++ b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
@@ -7,6 +7,9 @@
   udevCheckHook,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nxp-pn5xx";
   version = "0-unstable-2026-07-16-${kernel.version}";
@@ -22,12 +25,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNELRELEASE=${kernel.modDirVersion}"
-    "BUILD_KERNEL_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)/lib/modules/${kernel.modDirVersion}"
+    "BUILD_KERNEL_PATH=${KDIR}/build"
+    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_DIR=kernel/drivers/nfc"
   ];
 
   doInstallCheck = true;
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
+
   postInstall = ''
     mkdir -p $out/etc/udev/rules.d
     echo 'SUBSYSTEM=="misc", KERNEL=="pn544", MODE="0666", GROUP="dialout"' > $out/etc/udev/rules.d/99-nxp-pn5xx.rules
