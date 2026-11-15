From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.qc71_laptop: install module through modules_install
Date: Sun, 15 Nov 2026 02:21:56 +0000
Message-ID: <588440.patch.d7ae7781cc5f@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440/commits/d7ae7781cc5ff2a40b2b9ed936bc8830196c82c9
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── extra
                └── qc71_laptop.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── extra
                ├── qc71_laptop.ko.cer
                └── qc71_laptop.ko.xz
```
---
 .../os-specific/linux/qc71_laptop/default.nix | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
index f326f7763ba7..4c3245bc829d 100644
--- a/pkgs/os-specific/linux/qc71_laptop/default.nix
+++ b/pkgs/os-specific/linux/qc71_laptop/default.nix
@@ -7,7 +7,10 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "qc71_laptop";
   version = "0-unstable-2025-01-07";
 
@@ -21,15 +24,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "VERSION=${version}"
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "VERSION=${finalAttrs.version}"
+    "KDIR=${KDIR}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D qc71_laptop.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}"
+    "M=$(PWD)"
+  ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
@@ -44,5 +51,6 @@ stdenv.mkDerivation rec {
       lucasfa
     ];
     platforms = [ "x86_64-linux" ];
+    broken = kernel.kernelOlder "6.6";
   };
-}
+})
