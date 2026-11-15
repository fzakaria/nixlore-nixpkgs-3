From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.rtl8821cu: install module through modules_install
Date: Sun, 15 Nov 2026 04:25:52 +0000
Message-ID: <588465.patch.e37b3ca94a4a@nixpkgs.nixlore.dev>
In-Reply-To: <588465@nixpkgs.nixlore.dev>
References: <588465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588465/commits/e37b3ca94a4a738878b186045ee04fbd381893e9
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── net
                    └── wireless
                        └── 8821cu.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── net
                    └── wireless
                        ├── 8821cu.ko.cer
                        └── 8821cu.ko.xz
```
---
 pkgs/os-specific/linux/rtl8821cu/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821cu/default.nix b/pkgs/os-specific/linux/rtl8821cu/default.nix
index 13968e41d98c..719c6994046b 100644
--- a/pkgs/os-specific/linux/rtl8821cu/default.nix
+++ b/pkgs/os-specific/linux/rtl8821cu/default.nix
@@ -7,6 +7,9 @@
   bc,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+in
 stdenv.mkDerivation {
   pname = "rtl8821cu";
   version = "${kernel.version}-unstable-2025-12-15";
@@ -21,7 +24,11 @@ stdenv.mkDerivation {
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
-  makeFlags = kernelModuleMakeFlags;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/net/wireless"
+  ];
 
   prePatch = ''
     substituteInPlace ./Makefile \
@@ -30,9 +37,13 @@ stdenv.mkDerivation {
       --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
   '';
 
-  preInstall = ''
-    mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}"
+    "M=$(PWD)"
+  ];
 
   enableParallelBuilding = true;
 
