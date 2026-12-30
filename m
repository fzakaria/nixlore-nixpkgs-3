From: "sterfield" <sterfield@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq_2: 2.0.2 -> 2.0.4
Date: Wed, 30 Dec 2026 21:39:59 +0000
Message-ID: <609584.patch.b88b61044313@nixpkgs.nixlore.dev>
In-Reply-To: <609584@nixpkgs.nixlore.dev>
References: <609584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609584/commits/b88b61044313ab4c11cbec5a287277733a5c1c6f
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/lo/logseq_2/bump-node-abi.patch | 16 ++++++++--------
 pkgs/by-name/lo/logseq_2/package.nix         | 10 +++++-----
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/lo/logseq_2/bump-node-abi.patch b/pkgs/by-name/lo/logseq_2/bump-node-abi.patch
index 16211193f990..54b8f1acc1d1 100644
--- a/pkgs/by-name/lo/logseq_2/bump-node-abi.patch
+++ b/pkgs/by-name/lo/logseq_2/bump-node-abi.patch
@@ -1,5 +1,5 @@
 diff --git a/resources/package.json b/resources/package.json
-index a000b73..b97cf54 100644
+index 5ba05d4..4e1aa5e 100644
 --- a/resources/package.json
 +++ b/resources/package.json
 @@ -64,7 +64,7 @@
@@ -12,7 +12,7 @@ index a000b73..b97cf54 100644
    "pnpm": {
      "onlyBuiltDependencies": [
 diff --git a/resources/pnpm-lock.yaml b/resources/pnpm-lock.yaml
-index 49d38e1..1d350ec 100644
+index 6a6aa00..2f78e00 100644
 --- a/resources/pnpm-lock.yaml
 +++ b/resources/pnpm-lock.yaml
 @@ -5,7 +5,7 @@ settings:
@@ -21,10 +21,10 @@ index 49d38e1..1d350ec 100644
  overrides:
 -  node-abi: 4.28.0
 +  node-abi: 4.40.0
+   '@electron/universal@2.0.3>minimatch': 11.0.1
+   app-builder-lib@26.17.0>minimatch: 11.0.1
  
- importers:
- 
-@@ -1333,8 +1333,8 @@ packages:
+@@ -1338,8 +1338,8 @@ packages:
    nice-try@1.0.5:
      resolution: {integrity: sha512-1nh45deeb5olNY7eX82BkPO7SSxR5SSYJiPTrTdFUVYwAl8CKMA5N9PjTYkHiRjisVcxcQ1HXdLhx2qxxJzLNQ==}
  
@@ -35,7 +35,7 @@ index 49d38e1..1d350ec 100644
      engines: {node: '>=22.12.0'}
  
    node-addon-api@4.3.0:
-@@ -2151,7 +2151,7 @@ snapshots:
+@@ -2158,7 +2158,7 @@ snapshots:
      dependencies:
        '@malept/cross-spawn-promise': 2.0.0
        debug: 4.4.3
@@ -44,7 +44,7 @@ index 49d38e1..1d350ec 100644
        node-api-version: 0.2.1
        node-gyp: 12.4.0
        read-binary-file-arch: 1.0.6
-@@ -3482,7 +3482,7 @@ snapshots:
+@@ -3488,7 +3488,7 @@ snapshots:
  
    nice-try@1.0.5: {}
  
@@ -53,7 +53,7 @@ index 49d38e1..1d350ec 100644
      dependencies:
        semver: 7.7.4
  
-@@ -3657,7 +3657,7 @@ snapshots:
+@@ -3663,7 +3663,7 @@ snapshots:
        minimist: 1.2.8
        mkdirp-classic: 0.5.3
        napi-build-utils: 2.0.0
diff --git a/pkgs/by-name/lo/logseq_2/package.nix b/pkgs/by-name/lo/logseq_2/package.nix
index 6077234cd3c6..08197ee4c9fc 100644
--- a/pkgs/by-name/lo/logseq_2/package.nix
+++ b/pkgs/by-name/lo/logseq_2/package.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq";
-  version = "2.0.2";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "logseq";
     repo = "logseq";
     tag = finalAttrs.version;
-    hash = "sha256-rsVjF5LywZoQda9w6mobfnOdbZWo56inz/27jNzUTmo=";
+    hash = "sha256-qJl07kcxQJbfoIhnj6zIPhdZlQXD4WJxKMf/KMy7zU0=";
   };
 
   patches = [
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) src patches;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-xdEEk5N/G0wGHBYvFLe8N2EL66DYUpVpCSHkvvbsIuE=";
+    hash = "sha256-6V2jTXdDaEYUyktYlQGKh9swWhsAOFXoKDXTJcEOx8g=";
   };
 
   cliPnpmDeps = fetchPnpmDeps {
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     postPatch = "cd resources";
     pnpmInstallFlags = [ "--ignore-workspace" ];
     fetcherVersion = 3;
-    hash = "sha256-qSpEC2gTLn785MbJIfqJhtVjN4PObhbk9UxGJDw1wjs=";
+    hash = "sha256-xEw5h59L9C4ShriTGZ0tsOCaYPktrXNgUMAITrvpNvg=";
   };
 
   clojureHome = stdenv.mkDerivation {
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     dontFixup = true;
 
-    outputHash = "sha256-Iv/NFCmpMtkUHSlFAKGdZ4OHzQMMsOM7jTivYSTHgMQ=";
+    outputHash = "sha256-3DnCK5JDkbuAL8Nf1i5rgpSS2HjDv77bGYLc4UJEdRU=";
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
   };
