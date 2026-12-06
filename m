From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] renovate: 44.262.1 -> 45.39.3
Date: Sun, 06 Dec 2026 11:24:28 +0000
Message-ID: <598285.patch.80a625319038@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/80a625319038d6968a6a30edba5b7a66491814c6
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206112428.7jgBh67nMndR6OKY5YfA3pT716xj-fjBRueWjdvlXdo@z>

Diff: https://github.com/renovatebot/renovate/compare/44.262.1...45.39.3

Changelog: https://github.com/renovatebot/renovate/releases/tag/45.0.0
Changelog: https://github.com/renovatebot/renovate/releases/tag/45.39.3
---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0af23987f66d..639c01a97fd9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -34,6 +34,8 @@
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
 
+- `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 05ddb1b0282b..8b401438790f 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.262.1";
+  version = "45.39.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-L3J3ATlm+kbVkX35aJjdGCzsUtZpYFCPanyu/eWpPH4=";
+    hash = "sha256-c+H885gVKnRj34Lj5X8/SJQEE3fZTx+u4IigNXA5Vek=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-aXvcNgdIRB+0QudcJRJ6Tu9z7T8OAqupGHYxGBdpDgg=";
+    hash = "sha256-OPFBZau9827ys8GBZf2yjF9yupZiqvaou+75b6ewsRM=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
