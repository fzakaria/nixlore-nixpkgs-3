From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.corefreq: install module through modules_install
Date: Sat, 19 Dec 2026 17:27:46 +0000
Message-ID: <604737.patch.0956fec2ac09@nixpkgs.nixlore.dev>
In-Reply-To: <604737@nixpkgs.nixlore.dev>
References: <604737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604737/commits/0956fec2ac096a5545356ff82052d6620d0a54c0
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
├── bin
│   ├── corefreq-cli
│   └── corefreqd
└── lib
    └── modules
        └── 6.18.68
            └── updates
                └── corefreqk.ko.xz
```

```text
./result
├── bin
│   ├── corefreq-cli
│   └── corefreqd
└── lib
    └── modules
        └── 6.18.68
            └── updates
                ├── corefreqk.ko.cer
                └── corefreqk.ko.xz
```
---
 pkgs/os-specific/linux/corefreq/default.nix | 38 +++++++++++++++------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/corefreq/default.nix b/pkgs/os-specific/linux/corefreq/default.nix
index d6e0ca01d286..56905dc5e6e2 100644
--- a/pkgs/os-specific/linux/corefreq/default.nix
+++ b/pkgs/os-specific/linux/corefreq/default.nix
@@ -3,11 +3,15 @@
   stdenv,
   fetchFromGitHub,
   kernel,
+  kernelModuleMakeFlags,
   # See the official readme for a list of optional flags:
   # https://github.com/cyring/CoreFreq/blob/master/README.md
   extraFlags ? [ ],
 }:
 
+let
+  KERNELREL = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "corefreq";
   version = "2.1.2";
@@ -22,17 +26,31 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   env.NIX_CFLAGS_COMPILE = "-I${finalAttrs.src}/${stdenv.hostPlatform.qemuArch}";
-  makeFlags = [
-    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)"
-  ]
-  ++ extraFlags;
-
-  preInstall = ''
-    mkdir -p $out/bin
-  '';
 
-  installFlags = [ "PREFIX=$(out)" ];
+  makeFlags =
+    kernelModuleMakeFlags
+    ++ [
+      "KERNELREL=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+      "KERNELDIR=${KERNELREL}/build"
+      "INSTALL_MOD_PATH=$(out)"
+      "INSTALL_MOD_DIR=updates"
+      "CC=${stdenv.cc.targetPrefix}cc"
+      "PREFIX=$(out)"
+    ]
+    ++ extraFlags;
+
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KERNELREL}/build"
+    "M=$(PWD)/build"
+  ];
+
+  postInstall = ''
+    mkdir $out/bin
+    install -Dm555 $(pwd)/build/corefreq-cli $(pwd)/build/corefreqd $out/bin/
+  '';
 
   meta = {
     description = "CPU monitoring and tuning software designed for 64-bit processors";
