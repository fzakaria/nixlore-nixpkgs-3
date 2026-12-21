From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8852bu: install module through modules_install
Date: Mon, 21 Dec 2026 06:04:47 +0000
Message-ID: <605354.patch.5f4b0aa15ed2@nixpkgs.nixlore.dev>
In-Reply-To: <605354@nixpkgs.nixlore.dev>
References: <605354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605354/commits/5f4b0aa15ed2b715df7efc833069fd944021c123
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR

```text
./result
├── lib
│   └── modules
│       └── 6.18.70
│           └── kernel
│               └── net
│                   └── wireless
│                       └── 8852bu.ko
└── usr
    └── lib
        └── systemd
            └── system-sleep
```

- after PR

```text
./result
├── lib
│   └── modules
│       └── 6.18.70
│           └── kernel
│               └── net
│                   └── wireless
│                       ├── 8852bu.ko.cer
│                       └── 8852bu.ko.xz
└── usr
    └── lib
        └── systemd
            └── system-sleep
```
---
 pkgs/os-specific/linux/rtl8852bu/default.nix | 37 ++++++++++++++------
 1 file changed, 26 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
index 08e91f5a4de7..5bfd34fd6883 100644
--- a/pkgs/os-specific/linux/rtl8852bu/default.nix
+++ b/pkgs/os-specific/linux/rtl8852bu/default.nix
@@ -3,9 +3,14 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
   bc,
   nukeReferences,
 }:
+
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtl8852bu";
   version = "${kernel.version}-unstable-2026-10-02";
@@ -43,26 +48,36 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail /lib/modules "${kernel.dev}/lib/modules"
   '';
 
-  makeFlags = [
-    "ARCH=${stdenv.hostPlatform.linuxArch}"
-    ("CONFIG_PLATFORM_I386_PC=" + (if stdenv.hostPlatform.isx86 then "y" else "n"))
-    ("CONFIG_PLATFORM_ARM_RPI=" + (if stdenv.hostPlatform.isAarch then "y" else "n"))
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-  ];
+  makeFlags =
+    kernelModuleMakeFlags
+    ++ [
+      "ARCH=${stdenv.hostPlatform.linuxArch}"
+      ("CONFIG_PLATFORM_I386_PC=" + (if stdenv.hostPlatform.isx86 then "y" else "n"))
+      ("CONFIG_PLATFORM_ARM_RPI=" + (if stdenv.hostPlatform.isAarch then "y" else "n"))
+      "INSTALL_MOD_PATH=$(out)"
+      "INSTALL_MOD_DIR=kernel/net/wireless"
+      "KCFLAGS=-Wno-designated-init" # Similar to 79c1cf6
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    ];
 
   preInstall = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
     mkdir -p "$out/usr/lib/systemd/system-sleep"
   '';
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
+
   postInstall = ''
     nuke-refs $out/lib/modules/*/kernel/net/wireless/*.ko
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-designated-init"; # Similar to 79c1cf6
-
   enableParallelBuilding = true;
 
   # Use of the rtl8852bu and rtl8832bu drivers should no longer be required in Linux kernel version '7.2' and greater.
