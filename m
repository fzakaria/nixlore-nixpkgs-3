From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ch9344: install module through modules_install
Date: Sat, 19 Dec 2026 02:57:51 +0000
Message-ID: <604498.patch.8856e8b034b5@nixpkgs.nixlore.dev>
In-Reply-To: <604498@nixpkgs.nixlore.dev>
References: <604498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604498/commits/8856e8b034b5c7b6c978b8488d239c3e9cdd68ad
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── usb
                └── serial
                    └── ch9344.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── usb
                └── serial
                    ├── ch9344.ko.cer
                    └── ch9344.ko.xz
```
---
 pkgs/os-specific/linux/ch9344/default.nix | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/ch9344/default.nix b/pkgs/os-specific/linux/ch9344/default.nix
index 63d9223d6c9d..a0b2eb52a461 100644
--- a/pkgs/os-specific/linux/ch9344/default.nix
+++ b/pkgs/os-specific/linux/ch9344/default.nix
@@ -6,6 +6,9 @@
   kernelModuleMakeFlags,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation rec {
   pname = "ch9344";
   version = "2.3";
@@ -24,22 +27,27 @@ stdenv.mkDerivation rec {
   ];
 
   sourceRoot = "${src.name}/driver";
-  hardeningDisable = [ "pic" ];
-  nativeBuildInputs = kernel.moduleBuildDependencies;
 
   preBuild = ''
     substituteInPlace Makefile --replace "KERNELDIR :=" "KERNELDIR ?="
   '';
 
+  hardeningDisable = [ "pic" ];
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
   makeFlags = kernelModuleMakeFlags ++ [
-    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KERNELDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=usb/serial"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D ch9344.ko $out/lib/modules/${kernel.modDirVersion}/usb/serial/ch9344.ko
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
     homepage = "https://www.wch-ic.com/";
