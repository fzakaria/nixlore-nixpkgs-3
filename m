From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-meta: use goolm, drop libolm support
Date: Wed, 16 Dec 2026 18:32:12 +0000
Message-ID: <603332.patch.caaa10f62692@nixpkgs.nixlore.dev>
In-Reply-To: <603332@nixpkgs.nixlore.dev>
References: <603332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603332/commits/caaa10f62692a176e57e86fd688990666b95af78
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md     |  2 ++
 pkgs/by-name/ma/mautrix-meta/package.nix | 10 ----------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 77b5c6f6d24e..15431e4388c9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -44,6 +44,8 @@
   API keys now need scopes for the resources they manage, and several `pocketid_application_config` attributes were removed.
   See the [upstream pull request](https://github.com/pocket-id/terraform-provider-pocketid/pull/140) for details.
 
+- `mautrix-meta` has been updated, which now builds with goolm by default, and the `withGoolm` argument was removed.
+
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 76e90d42fe5d..9c570e1d47c3 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -4,15 +4,8 @@
   nix-update-script,
   lib,
   nixosTests,
-  olm,
   testers,
   mautrix-meta,
-  # This option enables the use of an experimental pure-Go implementation of the
-  # Olm protocol instead of libolm for end-to-end encryption. Using goolm is not
-  # recommended by the mautrix developers, but they are interested in people
-  # trying it out in non-production-critical environments and reporting any
-  # issues they run into.
-  withGoolm ? false,
 }:
 
 buildGoModule (finalAttrs: {
@@ -32,9 +25,6 @@ buildGoModule (finalAttrs: {
     hash = "sha256-r3kwDCEwifBGK6xSdthK3o7eTMS5OLgBqGpFvkCYWDQ=";
   };
 
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional (!withGoolm) "libolm";
-
   vendorHash = "sha256-4pUN3cR837PAkehP1OKivibrnfGaD3q/MG9KGgM/mPU=";
 
   ldflags = [
