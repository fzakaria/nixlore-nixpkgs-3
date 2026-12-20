From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.mwprocapture: install module through modules_install
Date: Sun, 20 Dec 2026 03:08:12 +0000
Message-ID: <604922.patch.0644dd2751dc@nixpkgs.nixlore.dev>
In-Reply-To: <604922@nixpkgs.nixlore.dev>
References: <604922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604922/commits/0644dd2751dc594690710139e0b395403d949bda
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Before PR

```text
./result
├── bin
│   ├── mwcap-control
│   └── mwcap-info
├── lib
│   ├── modules
│   │   └── 6.18.63
│   │       └── updates
│   │           └── ProCapture.ko.xz
│   └── udev
│       └── rules.d
│           └── 10-procapture-event-dev.rules
└── res
    ├── Locking.png
    ├── NoSignal.png
    ├── OSDExample.png
    ├── Template.png
    └── Unsupported.png
```

- After PR

```text
./result
├── bin
│   ├── mwcap-control
│   └── mwcap-info
├── lib
│   ├── modules
│   │   └── 6.18.63
│   │       └── updates
│   │           ├── ProCapture.ko.cer
│   │           └── ProCapture.ko.xz
│   └── udev
│       └── rules.d
│           └── 10-procapture-event-dev.rules
└── res
    ├── Locking.png
    ├── NoSignal.png
    ├── OSDExample.png
    ├── Template.png
    └── Unsupported.png
```
---
 .../linux/mwprocapture/default.nix            | 30 ++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index 0fa8c3bc1648..a47543f933ab 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   kernel,
+  kernelModuleMakeFlags,
   alsa-lib,
 }:
 
@@ -15,35 +16,42 @@ let
     alsa-lib
   ];
 
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mwprocapture";
   subVersion = "1.3.4458";
-  version = "${subVersion}-${kernel.version}";
+  version = "${finalAttrs.subVersion}-${kernel.version}";
 
   src = fetchurl {
-    url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${subVersion}.tar.gz";
+    url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${finalAttrs.subVersion}.tar.gz";
     sha256 = "sha256-qdE4+ziaf8BZnJxoEQKYS2PFaCXcjv9923ayB/bDm3w=";
   };
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  sourceRoot = "ProCaptureForLinux_${finalAttrs.subVersion}/src";
 
-  preConfigure = ''
-    cd ./src
-    export INSTALL_MOD_PATH="$out"
-  '';
+  nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [
     "pic"
     "format"
   ];
 
-  makeFlags = [
-    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-fallthrough";
 
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
+
   postInstall = ''
     cd ../
     mkdir -p $out/bin
@@ -72,4 +80,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ flexiondotorg ];
     platforms = lib.platforms.linux;
   };
-}
+})
