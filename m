From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] omp: 19.2.1 -> 19.4.0
Date: Thu, 26 Nov 2026 14:41:05 +0000
Message-ID: <593662.patch.4d875a45f8d6@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/4d875a45f8d6141c1ad620747b0bea660e4ed1d8
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144105.tilGFpvE5wIAMshpLPRalgO7gI8XMs0OD7c_v-3kCjU@z>

Diff: https://github.com/can1357/oh-my-pi/compare/v19.2.1...v19.4.0

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.0

Assisted-By: OpenAI GPT-6.2 Sol in omp/19.2.1
---
 pkgs/by-name/om/omp/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 13d92d333ad3..431d1e5529bb 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -34,7 +34,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.2.1";
+  version = "19.4.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -43,18 +43,25 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eAS8dfeVmTOG/4vhVtK1ATblh2TfSdp8JTPWZ1Y0Siw=";
+    hash = "sha256-vzQog5Z5s9HjeGSumhxQkq363bowagyXDq7ztUB8eR0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-JgeCMcBV1TMYJ6uJh5iA9UR8/hduPGL+Y/gOCDGOPLs=";
+    hash = "sha256-NtIxxnixHUzuFbym3QcNgLkUxXbh38umuWSiKDrSVRY=";
   };
 
   postPatch = ''
     substituteInPlace packages/coding-agent/src/cli.ts \
       --replace-fail 'if (Bun.semver.order(Bun.version, MIN_BUN_VERSION) < 0)' 'if (false)'
-
+  ''
+  # Cargo 1.102 stabilizes profile.trim-paths.
+  + lib.optionalString (lib.versionOlder rustPlatform.rust.rustc.version "1.102") ''
+    substituteInPlace .cargo/config.toml \
+      --replace-fail 'embed-metadata = false' "" \
+      --replace-fail 'checksum-freshness = true' "" \
+      --replace-fail 'fingerprint = "content"' "" \
+      --replace-fail 'trim-paths = "all"' ""
   ''
   + lib.optionalString (lib.versionOlder rustPlatform.rust.rustc.version "1.101") ''
     substituteInPlace Cargo.toml \
@@ -106,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Prevents breaking symlinks in node_modules
     dontFixup = true;
 
-    outputHash = "sha256-vaHHl+2xGbMCJcV5PGhYx0EbMBJ6BdCwYt3OWXEB9Ls=";
+    outputHash = "sha256-gRWIgz0saD5o4QxmbxGytNmQUz0IhBi8rcMTjjB0xIk=";
     outputHashMode = "recursive";
   };
 
