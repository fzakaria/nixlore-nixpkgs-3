From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] libseccomp: fix build on e2k
Date: Sat, 05 Dec 2026 09:45:01 +0000
Message-ID: <597868.patch.1f1eacc7df7d@nixpkgs.nixlore.dev>
In-Reply-To: <597868@nixpkgs.nixlore.dev>
References: <597868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597868/commits/1f1eacc7df7dcf89f6ac6a37f277c7e6e0f9b28f
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205094501.iz9-sRmr0ghQmSvIy7wduOMk24tFbi0e1jquzomYHTM@z>

---
 pkgs/by-name/li/libseccomp/package.nix | 49 +++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index 200e5b5857dc..ae994f9995fd 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   getopt,
   util-linuxMinimal,
   which,
@@ -9,6 +10,7 @@
   nix-update-script,
   python3Packages,
   testers,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +22,36 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-a4RdNSxteIfY0TTEPYaFDUD13O4RrRZ1wYGXrk2GnUI=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isElbrus [
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/899b7aba1a12f7028866e56137d6781941d3f336.patch";
+      hash = "sha256-WiuasvoHt/GIgaOxOkDZzjnVMUCzyXwP6svU1XPUQUQ=";
+    })
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/9d9165d71763143d71198ad1f47e2d0efae5aa25.patch";
+      hash = "sha256-AeX+MYRDLdgRSwhTE5RmKEw1qXABNTWK7odT6dateOI=";
+    })
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/4d025873510ca2305215e14f6e5a247235c1816b.patch";
+      excludes = [
+        ".gitignore"
+      ];
+      hash = "sha256-qIClyOgVuIHFX19DVdRV9VyZ7XAPRgV25WLonq2iHqI=";
+    })
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/f51e1857530bfa5984cb38e5fbeaf0e28e8ac45c.patch";
+      hash = "sha256-vl9OBisSkb910OcXS4WgDwLWpwq/oJymC5s0dzXN3Kc=";
+    })
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/c180b817c38601d80444de2531bf7b9599e54112.patch";
+      hash = "sha256-DHn9FPz3x97bGrpWPsTef+gWBpT0t7x0HIfZmP1C7Lw=";
+    })
+    (fetchpatch2 {
+      url = "https://git.openelbrus.ru/arrowd/libseccomp/-/commit/f5d569a04be005aca58002db4cb0fed2c983eb04.patch";
+      hash = "sha256-T8MnyhKzqiKx7QsJXUBN3SDF2KyklBBf83sanc+ztFM=";
+    })
+  ];
+
   outputs = [
     "out"
     "lib"
@@ -28,15 +60,30 @@ stdenv.mkDerivation (finalAttrs: {
     "pythonsrc"
   ];
 
-  nativeBuildInputs = [ gperf ];
+  nativeBuildInputs = [
+    gperf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElbrus [
+    python3Packages.python
+    autoreconfHook
+  ];
+
   buildInputs = [ getopt ];
 
   strictDeps = true;
 
   postPatch = ''
     patchShebangs .
+  ''
+  + lib.optionalString stdenv.hostPlatform.isElbrus ''
+    chmod +x src/merge-syscalls-csvs.py
+    patchShebangs --build src/merge-syscalls-csvs.py
   '';
 
+  # FIXME: This is clearly not how this is supposed to work
+  ${if stdenv.hostPlatform.isElbrus then "NIX_CFLAGS_COMPILE" else null} =
+    "-DEM_MCST_ELBRUS=175 -DAUDIT_ARCH_E2K=0xC00000AF";
+
   nativeCheckInputs = [
     util-linuxMinimal
     which
