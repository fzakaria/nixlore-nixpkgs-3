From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.shufflecake: install module through modules_install
Date: Fri, 18 Dec 2026 03:28:38 +0000
Message-ID: <604046.patch.d1e1ec516856@nixpkgs.nixlore.dev>
In-Reply-To: <604046@nixpkgs.nixlore.dev>
References: <604046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604046/commits/d1e1ec5168563a922ce8209b3508d2ce03f8928a
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
├── lib
│   └── modules
│       └── 6.18.67
│           └── drivers
│               └── md
│                   └── dm-sflc.ko
└── nix-support
    └── propagated-build-inputs

./result-bin
├── sflc
└── shufflecake -> sflc
```

```text
./result
├── lib
│   └── modules
│       └── 6.18.68
│           └── drivers
│               └── md
│                   ├── dm-sflc.ko.cer
│                   └── dm-sflc.ko.xz
└── nix-support
    └── propagated-build-inputs
./result-bin
├── sflc
└── shufflecake -> sflc
```
---
 .../os-specific/linux/shufflecake/default.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index 6d72e23d4f17..6366f6c16773 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -7,6 +7,10 @@
   libgcrypt,
   lvm2,
 }:
+
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
   pname = "shufflecake";
@@ -27,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags =
     kernelModuleMakeFlags
     ++ [
-      "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "KERNEL_DIR=${KDIR}/build"
+      "INSTALL_MOD_PATH=${placeholder "out"}"
+      "INSTALL_MOD_DIR=drivers/md"
     ]
     # Use wrapped gcc compiler since the unwrapped one fails to find the
     # headers.
@@ -40,8 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
     "bin"
   ];
 
-  installPhase = ''
-    install -Dm444 dm-sflc/dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)/dm-sflc"
+  ];
+
+  postInstall = ''
     install -Dm555 sflc/build/bin/sflc $bin/sflc
     # v0.6 provides an alias for pre-v0.6 compatibility
     ln -s sflc $bin/shufflecake
