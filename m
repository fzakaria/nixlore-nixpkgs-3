From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dddvb: install module through modules_install
Date: Mon, 21 Dec 2026 04:34:27 +0000
Message-ID: <605336.patch.5be2b64291b2@nixpkgs.nixlore.dev>
In-Reply-To: <605336@nixpkgs.nixlore.dev>
References: <605336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605336/commits/5be2b64291b2fa8ee76f7a73d2bb09550dcc0862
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
            └── updates
                ├── ddbridge
                │   ├── ddbridge.ko.xz
                │   └── octonet.ko.xz
                ├── dvb-core
                │   └── dvb-core.ko.xz
                └── frontends
                    ├── cxd2099.ko.xz
                    ├── cxd2843.ko.xz
                    ├── drxk.ko.xz
                    ├── lnbh25.ko.xz
                    ├── lnbp21.ko.xz
                    ├── mxl5xx.ko.xz
                    ├── stv0367dd.ko.xz
                    ├── stv090x.ko.xz
                    ├── stv0910.ko.xz
                    ├── stv6110x.ko.xz
                    ├── stv6111.ko.xz
                    ├── tda18212dd.ko.xz
                    └── tda18271c2dd.ko.xz

8 directories, 16 files
```

- after PR

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── updates
                ├── ddbridge
                │   ├── ddbridge.ko.cer
                │   ├── ddbridge.ko.xz
                │   ├── octonet.ko.cer
                │   └── octonet.ko.xz
                ├── dvb-core
                │   ├── dvb-core.ko.cer
                │   └── dvb-core.ko.xz
                └── frontends
                    ├── cxd2099.ko.cer
                    ├── cxd2099.ko.xz
                    ├── cxd2843.ko.cer
                    ├── cxd2843.ko.xz
                    ├── drxk.ko.cer
                    ├── drxk.ko.xz
                    ├── lnbh25.ko.cer
                    ├── lnbh25.ko.xz
                    ├── lnbp21.ko.cer
                    ├── lnbp21.ko.xz
                    ├── mxl5xx.ko.cer
                    ├── mxl5xx.ko.xz
                    ├── stv0367dd.ko.cer
                    ├── stv0367dd.ko.xz
                    ├── stv090x.ko.cer
                    ├── stv090x.ko.xz
                    ├── stv0910.ko.cer
                    ├── stv0910.ko.xz
                    ├── stv6110x.ko.cer
                    ├── stv6110x.ko.xz
                    ├── stv6111.ko.cer
                    ├── stv6111.ko.xz
                    ├── tda18212dd.ko.cer
                    ├── tda18212dd.ko.xz
                    ├── tda18271c2dd.ko.cer
                    └── tda18271c2dd.ko.xz

8 directories, 32 files
```
---
 pkgs/os-specific/linux/dddvb/default.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/dddvb/default.nix b/pkgs/os-specific/linux/dddvb/default.nix
index 455eec375764..84696e44f270 100644
--- a/pkgs/os-specific/linux/dddvb/default.nix
+++ b/pkgs/os-specific/linux/dddvb/default.nix
@@ -3,8 +3,12 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dddvb";
   version = "0.9.42";
@@ -22,16 +26,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  # package requires -Wno-format which collides with -Wformat-security
-  env.NIX_CFLAGS_COMPILE = "-Wno-format-security";
-
-  makeFlags = [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=$(out)"
+    "INSTALL_MOD_DIR=updates"
+    "CFLAGS=-Wall -Wno-unused -Wno-format -Wno-format-security" # package requires -Wno-format which collides with -Wformat-security
+    "CC=${stdenv.cc.targetPrefix}cc"
     "MDIR=$(out)"
   ];
 
   enableParallelBuilding = true;
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
+
   meta = {
     homepage = "https://github.com/DigitalDevices/dddvb";
     description = "Device driver for all Digital Devices DVB demodulator and modulator cards";
