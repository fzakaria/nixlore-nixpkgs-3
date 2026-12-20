From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.mwprocapture: install module through modules_install
Date: Sun, 20 Dec 2026 03:08:12 +0000
Message-ID: <604922.patch.8658a08becb8@nixpkgs.nixlore.dev>
In-Reply-To: <604922@nixpkgs.nixlore.dev>
References: <604922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604922/commits/8658a08becb8dc8d19739addfa75a57223831fea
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
 .../linux/mwprocapture/default.nix            | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index 0fa8c3bc1648..a5198b4f9902 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   kernel,
+  kernelModuleMakeFlags,
   alsa-lib,
 }:
 
@@ -15,6 +16,7 @@ let
     alsa-lib
   ];
 
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
 in
 stdenv.mkDerivation rec {
   pname = "mwprocapture";
@@ -26,24 +28,30 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-qdE4+ziaf8BZnJxoEQKYS2PFaCXcjv9923ayB/bDm3w=";
   };
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  sourceRoot = "ProCaptureForLinux_${subVersion}/src";
 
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
