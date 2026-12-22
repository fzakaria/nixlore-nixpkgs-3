From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.openafs: sign kernel module
Date: Tue, 22 Dec 2026 03:41:59 +0000
Message-ID: <605838.patch.b7496b8566b4@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838/commits/b7496b8566b4b7397ed2b13deffd85b48a53c89a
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
index 9a27ad87cc77..81ac5511714e 100644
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
+    xz --threads=1 --check=crc32 --lzma2=dict=512KiB ${modDestDir}/libafs.ko # https://www.kernel.org/doc/html/latest/staging/xz.html#notes-on-compression-options
   '';
 
   passthru.tests = { inherit (nixosTests) openafs; };
