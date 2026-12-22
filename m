From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openafs: sign kernel module
Date: Tue, 22 Dec 2026 03:41:59 +0000
Message-ID: <605838.patch.a943e0e462ff@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838/commits/a943e0e462ff984a4b8ff4ae0c9107a107cabc9f
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/issues/575192

- before PR:

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── extra
                └── openafs
                    └── libafs.ko.xz
```

- after PR:

```text
./result
└── lib
    └── modules
        └── 6.18.70
            └── extra
                └── openafs
                    ├── libafs.ko.cer
                    └── libafs.ko.xz
```
---
 pkgs/by-name/op/openafs/module.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 9a27ad87cc77..7c99b8fa102e 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -12,6 +12,7 @@
   libtool_2,
   libkrb5,
   nixosTests,
+  kmodigest,
 }:
 
 let
@@ -37,6 +38,7 @@ stdenv.mkDerivation {
     perl
     which
     bison
+    kmodigest
   ]
   ++ kernel.moduleBuildDependencies;
 
@@ -64,7 +66,8 @@ stdenv.mkDerivation {
   installPhase = ''
     mkdir -p ${modDestDir}
     cp src/libafs/MODLOAD-*/libafs-${kernel.modDirVersion}.* ${modDestDir}/libafs.ko
-    xz -f ${modDestDir}/libafs.ko
+    kmodigest ${modDestDir}/libafs.ko
+    xz ${modDestDir}/libafs.ko
   '';
 
   passthru.tests = { inherit (nixosTests) openafs; };
