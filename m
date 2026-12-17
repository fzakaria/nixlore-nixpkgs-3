From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vendor-reset: install module through modules_install
Date: Thu, 17 Dec 2026 16:27:48 +0000
Message-ID: <603830.patch.1cb1ff38bd80@nixpkgs.nixlore.dev>
In-Reply-To: <603830@nixpkgs.nixlore.dev>
References: <603830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603830/commits/1cb1ff38bd80d8b8764b3267399934d647d1025a
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── kernel
                └── drivers
                    └── misc
                        └── vendor-reset.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.68
            └── kernel
                └── drivers
                    └── misc
                        ├── vendor-reset.ko.cer
                        └── vendor-reset.ko.xz
```
---
 .../linux/vendor-reset/default.nix            | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index a6cf4a55374a..3df63dac1896 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -6,6 +6,9 @@
   lib,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation {
   pname = "vendor-reset";
   version = "unstable-2026-06-29-${kernel.version}";
@@ -17,20 +20,26 @@ stdenv.mkDerivation {
     hash = "sha256-oOiMXIARMSDWm/PChfPV/hJEHe1258Infu4NXC6okn8=";
   };
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KVER=${kernel.modDirVersion}"
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/misc"
   ];
 
-  installPhase = ''
-    install -D vendor-reset.ko -t "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/misc/"
-  '';
+  installTargets = [ "modules_install" ];
 
-  enableParallelBuilding = true;
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     description = "Linux kernel vendor specific hardware reset module";
