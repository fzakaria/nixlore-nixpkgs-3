From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-ite8291r3: install module through modules_install
Date: Sat, 19 Dec 2026 21:07:03 +0000
Message-ID: <604798.patch.5aaf5b0a86b8@nixpkgs.nixlore.dev>
In-Reply-To: <604798@nixpkgs.nixlore.dev>
References: <604798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604798/commits/5aaf5b0a86b87653b3c3f92e199c95f5742ba916
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.69
            └── extra
                └── hid-ite8291r3.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── extra
                ├── hid-ite8291r3.ko.cer
                └── hid-ite8291r3.ko.xz
```
---
 .../linux/hid-ite8291r3/default.nix           | 25 ++++++++++++-------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-ite8291r3/default.nix b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
index 69ce61bd3790..634b7673eabd 100644
--- a/pkgs/os-specific/linux/hid-ite8291r3/default.nix
+++ b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
@@ -7,7 +7,10 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "hid-ite8291r3";
   version = "0-unstable-2026-07-31";
 
@@ -21,15 +24,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "VERSION=${version}"
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "VERSION=${finalAttrs.version}"
+    "KDIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D hid-ite8291r3.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
@@ -43,4 +50,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     broken = kernel.kernelOlder "5.9";
   };
-}
+})
