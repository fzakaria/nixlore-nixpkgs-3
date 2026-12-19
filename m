From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests.pnpm: add git hosted dependencies
Date: Sat, 19 Dec 2026 14:14:17 +0000
Message-ID: <604673.patch.5a4737aa3291@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673/commits/5a4737aa32917bfac6726717aaca2dd21b2e51de
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 95ca2af432f1c6787b4965e8191dad4f50bdda54)
---
 pkgs/test/pnpm/default.nix                    |  8 ++++----
 pkgs/test/pnpm/integration/src/package.json   |  3 +++
 pkgs/test/pnpm/integration/src/pnpm-lock.yaml | 11 +++++++++++
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 5a2f5db389b9..e3476b0915de 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -14,25 +14,25 @@
     pnpm = pnpm_11;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-/CwMd6V9Bp2kZASbbJQaNOG1ksbfuOQbwPs0p+zgn1E=";
+    pnpmDepsHash = "sha256-DaTcLGWd6QxndFVsRRceCPGn+UiwspYL60N5jwP6Iq4=";
   };
   pnpm_12_v4 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-P7cooRuXXB3qmSrw6nrWooM7HBTTtKpA/1H19YwZ6Ys=";
+    pnpmDepsHash = "sha256-A1p8RubUB32OgMaJrSWew6/DpydRUOMCrpmMI7Morew=";
   };
   pnpm_12_v5 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-nnc+cFYZcP6aaxG5hjLEAJ7fv8tAYoVAlE/sAFc/bw4=";
   };
   pnpm_12_v5_gvs = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = true;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-nnc+cFYZcP6aaxG5hjLEAJ7fv8tAYoVAlE/sAFc/bw4=";
   };
 
   # pnpm reverse dependencies that don't have a top-level package
diff --git a/pkgs/test/pnpm/integration/src/package.json b/pkgs/test/pnpm/integration/src/package.json
index 4f3e42f79375..aec678b66643 100644
--- a/pkgs/test/pnpm/integration/src/package.json
+++ b/pkgs/test/pnpm/integration/src/package.json
@@ -22,5 +22,8 @@
     "@unrs/resolver-binding-darwin-x64": "^1.12.2",
     "@unrs/resolver-binding-linux-x64-gnu": "^1.12.2",
     "@unrs/resolver-binding-win32-arm64-msvc": "^1.12.2"
+  },
+  "dependencies": {
+    "tinydate": "github:lukeed/tinydate#v1.3.0"
   }
 }
diff --git a/pkgs/test/pnpm/integration/src/pnpm-lock.yaml b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
index 2f3c551bdd11..eb4e54856d04 100644
--- a/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
+++ b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
@@ -7,6 +7,10 @@ settings:
 importers:
 
   .:
+    dependencies:
+      tinydate:
+        specifier: github:lukeed/tinydate#v1.3.0
+        version: https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0
     devDependencies:
       '@pnpm/npm-conf':
         specifier: 3.0.3
@@ -73,6 +77,11 @@ packages:
   proto-list@1.2.4:
     resolution: {integrity: sha512-vtK/94akxsTMhe0/cbfpR+syPuszcuwhqVjJq26CuNDgFGj682oRBXOP5MJpv2r7JtE8MsiepGIqvvOTBwn2vA==}
 
+  tinydate@https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0:
+    resolution: {gitHosted: true, integrity: sha512-tS3tIXXohaPqpzT4bXRUcDrs4Lw4udqoUI63YUE59plixx/JRtNhFKJHwHtLsd8EF/SlsLpoGFumRN+e3G/aog==, tarball: https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0}
+    version: 1.3.0
+    engines: {node: '>=4'}
+
   typescript@6.0.3:
     resolution: {integrity: sha512-y2TvuxSZPDyQakkFRPZHKFm+KKVqIisdg9/CZwm9ftvKXLP8NRWj38/ODjNbr43SsoXqNuAisEf1GdCxqWcdBw==}
     engines: {node: '>=14.17'}
@@ -119,6 +128,8 @@ snapshots:
 
   proto-list@1.2.4: {}
 
+  tinydate@https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0: {}
+
   typescript@6.0.3: {}
 
   undici-types@7.24.6: {}
