From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.linux-gpib: install module through modules_install
Date: Mon, 21 Dec 2026 02:27:05 +0000
Message-ID: <605317.patch.8e34a8f2b1e8@nixpkgs.nixlore.dev>
In-Reply-To: <605317@nixpkgs.nixlore.dev>
References: <605317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605317/commits/8e34a8f2b1e8125c30479f7d7c604c30bf40f605
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Before PR

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── gpib
                ├── agilent_82350b
                │   └── agilent_82350b.ko.xz
                ├── agilent_82357a
                │   └── agilent_82357a.ko.xz
                ├── cb7210
                │   └── cb7210.ko.xz
                ├── cec
                │   └── cec_gpib.ko.xz
                ├── common
                │   └── gpib_common.ko.xz
                ├── eastwood
                │   └── fluke_gpib.ko.xz
                ├── fmh_gpib
                │   └── fmh_gpib.ko.xz
                ├── hp_82335
                │   └── hp82335.ko.xz
                ├── hp_82341
                │   └── hp_82341.ko.xz
                ├── ines
                │   └── ines_gpib.ko.xz
                ├── lpvo_usb_gpib
                │   └── lpvo_usb_gpib.ko.xz
                ├── nec7210
                │   └── nec7210.ko.xz
                ├── ni_usb
                │   └── ni_usb_gpib.ko.xz
                ├── tms9914
                │   └── tms9914.ko.xz
                ├── tnt4882
                │   └── tnt4882.ko.xz
                └── xyphro
                    └── xyphro_ugc.ko.xz

21 directories, 16 files
```

- After PR

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── gpib
                ├── agilent_82350b
                │   ├── agilent_82350b.ko.cer
                │   └── agilent_82350b.ko.xz
                ├── agilent_82357a
                │   ├── agilent_82357a.ko.cer
                │   └── agilent_82357a.ko.xz
                ├── cb7210
                │   ├── cb7210.ko.cer
                │   └── cb7210.ko.xz
                ├── cec
                │   ├── cec_gpib.ko.cer
                │   └── cec_gpib.ko.xz
                ├── common
                │   ├── gpib_common.ko.cer
                │   └── gpib_common.ko.xz
                ├── eastwood
                │   ├── fluke_gpib.ko.cer
                │   └── fluke_gpib.ko.xz
                ├── fmh_gpib
                │   ├── fmh_gpib.ko.cer
                │   └── fmh_gpib.ko.xz
                ├── hp_82335
                │   ├── hp82335.ko.cer
                │   └── hp82335.ko.xz
                ├── hp_82341
                │   ├── hp_82341.ko.cer
                │   └── hp_82341.ko.xz
                ├── ines
                │   ├── ines_gpib.ko.cer
                │   └── ines_gpib.ko.xz
                ├── lpvo_usb_gpib
                │   ├── lpvo_usb_gpib.ko.cer
                │   └── lpvo_usb_gpib.ko.xz
                ├── nec7210
                │   ├── nec7210.ko.cer
                │   └── nec7210.ko.xz
                ├── ni_usb
                │   ├── ni_usb_gpib.ko.cer
                │   └── ni_usb_gpib.ko.xz
                ├── tms9914
                │   ├── tms9914.ko.cer
                │   └── tms9914.ko.xz
                ├── tnt4882
                │   ├── tnt4882.ko.cer
                │   └── tnt4882.ko.xz
                └── xyphro
                    ├── xyphro_ugc.ko.cer
                    └── xyphro_ugc.ko.xz

21 directories, 32 files
```
---
 .../science/electronics/linux-gpib/kernel.nix  | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/linux-gpib/kernel.nix b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
index 9529f2ee1713..16de1b5afdfd 100644
--- a/pkgs/applications/science/electronics/linux-gpib/kernel.nix
+++ b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
@@ -3,9 +3,13 @@
   stdenv,
   fetchurl,
   kernel,
+  kernelModuleMakeFlags,
   pahole,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (
   import ./common.nix {
     inherit fetchurl lib;
@@ -19,13 +23,19 @@ stdenv.mkDerivation (
 
     buildInputs = [ pahole ] ++ kernel.moduleBuildDependencies;
 
-    makeFlags = [
-      "LINUX_SRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-      "LINUX_SSRCDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
+    makeFlags = kernelModuleMakeFlags ++ [
+      "LINUX_SRCDIR=${KDIR}/build"
+      "LINUX_SSRCDIR=${KDIR}/source"
+      "INSTALL_MOD_PATH=${placeholder "out"}"
+      "INSTALL_MOD_DIR=gpib"
     ];
 
+    installTargets = [ "modules_install" ];
+
     installFlags = [
-      "INSTALL_MOD_PATH=$(out)"
+      "-C"
+      "${KDIR}/build"
+      "M=$(PWD)/drivers/gpib"
     ];
   }
 )
