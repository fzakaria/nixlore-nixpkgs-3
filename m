From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.system76-acpi: install module through modules_install
Date: Sun, 20 Dec 2026 05:07:11 +0000
Message-ID: <604942.patch.e10218babc6e@nixpkgs.nixlore.dev>
In-Reply-To: <604942@nixpkgs.nixlore.dev>
References: <604942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604942/commits/e10218babc6e7ecc1492295a206dc1f018d5eefe
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- before PR

```text
./result
└── lib
    ├── modules
    │   └── 6.18.69
    │       └── misc
    │           └── system76_acpi.ko
    └── udev
        └── hwdb.d
            └── 99-system76-acpi-dkms.hwdb
```

- after PR

```text
./result
└── lib
    ├── modules
    │   └── 6.18.69
    │       └── misc
    │           ├── system76_acpi.ko.cer
    │           └── system76_acpi.ko.xz
    └── udev
        └── hwdb.d
            └── 99-system76-acpi-dkms.hwdb
```
---
 .../linux/system76-acpi/default.nix           | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/system76-acpi/default.nix b/pkgs/os-specific/linux/system76-acpi/default.nix
index 1d75eca019da..9212bd79aac7 100644
--- a/pkgs/os-specific/linux/system76-acpi/default.nix
+++ b/pkgs/os-specific/linux/system76-acpi/default.nix
@@ -3,7 +3,12 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
 }:
+
+let
+  KERNEL_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
   pname = "system76-acpi-module";
@@ -22,23 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  buildFlags = [
-    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  preBuild = ''
+    substituteInPlace Makefile --replace-fail "KERNEL_DIR =" "KERNEL_DIR ?="
+  '';
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNEL_DIR=${KERNEL_DIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=misc"
+    "KCFLAGS=-Wno-error=incompatible-pointer-types" # GCC 14 makes this an error by default, remove when fixed upstream
   ];
 
-  installPhase = ''
-    runHook preInstall
+  installTargets = [ "modules_install" ];
 
-    install -D system76_acpi.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76_acpi.ko
+  installFlags = [
+    "-C"
+    "${KERNEL_DIR}/build"
+    "M=$(PWD)"
+  ];
+
+  postInstall = ''
     mkdir -p $out/lib/udev/hwdb.d
     mv lib/udev/hwdb.d/* $out/lib/udev/hwdb.d
-
-    runHook postInstall
   '';
 
-  # GCC 14 makes this an error by default, remove when fixed upstream
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-
   meta = {
     maintainers = with lib.maintainers; [ ahoneybun ];
     license = lib.licenses.gpl2Only;
