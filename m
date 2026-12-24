From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tests.pnpm: add git hosted dependencies
Date: Thu, 24 Dec 2026 15:58:58 +0000
Message-ID: <606962.patch.6cb1b7f178f4@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/6cb1b7f178f432aaedb2da86b2d79cdcae2048ef
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155858.r7-1-vGOCDNj090Ia0k6WePDWQfBqI_AOeL07zu8CG0@z>

These should help test our tooling

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit b41a6133c731ba44d5a769d3900b039f800bd382)
---
 pkgs/test/pnpm/default.nix                    |  8 ++++----
 pkgs/test/pnpm/integration/src/package.json   |  4 ++++
 pkgs/test/pnpm/integration/src/pnpm-lock.yaml | 20 +++++++++++++++++++
 3 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 5a2f5db389b9..1fd837e66f02 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -14,25 +14,25 @@
     pnpm = pnpm_11;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-/CwMd6V9Bp2kZASbbJQaNOG1ksbfuOQbwPs0p+zgn1E=";
+    pnpmDepsHash = "sha256-T++Ns/qdRhZ4hko1OBjHYbpgJOJB6wyiXbDZPesjVnc=";
   };
   pnpm_12_v4 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-P7cooRuXXB3qmSrw6nrWooM7HBTTtKpA/1H19YwZ6Ys=";
+    pnpmDepsHash = "sha256-V4zcgJwSbwSat6SGFraiHJLwnsbhuxKJf3jQMtgjrMo=";
   };
   pnpm_12_v5 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-hekxYt6bidKGjALevDO27l1WAaE1zzF9xm91Vmafs4s=";
   };
   pnpm_12_v5_gvs = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = true;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-hekxYt6bidKGjALevDO27l1WAaE1zzF9xm91Vmafs4s=";
   };
 
   # pnpm reverse dependencies that don't have a top-level package
diff --git a/pkgs/test/pnpm/integration/src/package.json b/pkgs/test/pnpm/integration/src/package.json
index 4f3e42f79375..68d13cc34e36 100644
--- a/pkgs/test/pnpm/integration/src/package.json
+++ b/pkgs/test/pnpm/integration/src/package.json
@@ -22,5 +22,9 @@
     "@unrs/resolver-binding-darwin-x64": "^1.12.2",
     "@unrs/resolver-binding-linux-x64-gnu": "^1.12.2",
     "@unrs/resolver-binding-win32-arm64-msvc": "^1.12.2"
+  },
+  "dependencies": {
+    "gifenc": "github:mattdesl/gifenc#64842fca317b112a8590f8fef2bf3825da8f6fe3",
+    "tinydate": "github:lukeed/tinydate#v1.3.0"
   }
 }
diff --git a/pkgs/test/pnpm/integration/src/pnpm-lock.yaml b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
index 2f3c551bdd11..b90715f4c229 100644
--- a/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
+++ b/pkgs/test/pnpm/integration/src/pnpm-lock.yaml
@@ -7,6 +7,13 @@ settings:
 importers:
 
   .:
+    dependencies:
+      gifenc:
+        specifier: github:mattdesl/gifenc#64842fca317b112a8590f8fef2bf3825da8f6fe3
+        version: https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3
+      tinydate:
+        specifier: github:lukeed/tinydate#v1.3.0
+        version: https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0
     devDependencies:
       '@pnpm/npm-conf':
         specifier: 3.0.3
@@ -64,6 +71,10 @@ packages:
   config-chain@1.1.13:
     resolution: {integrity: sha512-qj+f8APARXHrM0hraqXYb2/bOVSV4PvJQlNZ/DVj0QrmNM2q2euizkeuVckQ57J+W0mRH6Hvi+k50M4Jul2VRQ==}
 
+  gifenc@https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3:
+    resolution: {gitHosted: true, integrity: sha512-xP/ugyNyXc2Go2SpipSltQx9LTL2qR/URxgRxs2VEpvKokR8xPOABiHCD1DWQVt1/gHX/6IBozamH/rgOLFLuQ==, tarball: https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3}
+    version: 1.0.3
+
   graceful-fs@4.2.10:
     resolution: {integrity: sha512-9ByhssR2fPVsNZj478qUUbKfmL0+t5BDVyjShtyZZLiK7ZDAArFFfopyOTj0M05wE2tJPisA4iTnnXl2YoPvOA==}
 
@@ -73,6 +84,11 @@ packages:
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
@@ -113,12 +129,16 @@ snapshots:
       ini: 1.3.8
       proto-list: 1.2.4
 
+  gifenc@https://codeload.github.com/mattdesl/gifenc/tar.gz/64842fca317b112a8590f8fef2bf3825da8f6fe3: {}
+
   graceful-fs@4.2.10: {}
 
   ini@1.3.8: {}
 
   proto-list@1.2.4: {}
 
+  tinydate@https://codeload.github.com/lukeed/tinydate/tar.gz/d4c65e0f67dc94cdffd1328e42ea2effcb973db0: {}
+
   typescript@6.0.3: {}
 
   undici-types@7.24.6: {}
