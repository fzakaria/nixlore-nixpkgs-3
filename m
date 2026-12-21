From: "Daniel Lazaro" <git@dlazaro.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] terraform-providers.pocket-id_pocketid: init at 3.1.0
Date: Mon, 21 Dec 2026 18:43:54 +0000
Message-ID: <605649.patch.9a10246444d8@nixpkgs.nixlore.dev>
In-Reply-To: <605649@nixpkgs.nixlore.dev>
References: <605649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605649/commits/9a10246444d84d77bc450c1d59884e12945a5c36
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221184354.9XgYGvG2D7ogZdApG2gYEG2Vdl6bTqHNtEwC8bGq_-Q@z>

The provider moved from Trozz to the pocket-id organization
(Trozz/pocketid -> pocket-id/pocketid). New releases are only published
under the new address.

3.x only supports Pocket ID v3 (which matches the current pocket-id
package in nixpkgs). It also removes several pocketid_application_config
attributes and requires scoped API keys.

https://github.com/pocket-id/terraform-provider-pocketid/releases/tag/v3.0.0
https://github.com/pocket-id/terraform-provider-pocketid/pull/140
---
 doc/release-notes/rl-2705.section.md                     | 5 +++++
 .../cluster/terraform-providers/providers.json           | 9 +++++++++
 2 files changed, 14 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4631cf489dc..0128f02ae977 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -36,6 +36,11 @@
 
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
+- `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
+  The new attribute starts at 3.1.0, which only supports Pocket ID v3. You should stay on provider 2.x if your server is still on Pocket ID v2.
+  API keys now need scopes for the resources they manage, and several `pocketid_application_config` attributes were removed.
+  See the [upstream pull request](https://github.com/pocket-id/terraform-provider-pocketid/pull/140) for details.
+
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index a5b008c24846..691f8df8e308 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -1101,6 +1101,15 @@
     "spdx": "MPL-2.0",
     "vendorHash": "sha256-oVTanZpCWs05HwyIKW2ajiBPz1HXOFzBAt5Us+EtTRw="
   },
+  "pocket-id_pocketid": {
+    "hash": "sha256-WG2MmgojOd0FDYtap3KBh8WJv4Wt2ZK1oLmNnMnG5FI=",
+    "homepage": "https://registry.terraform.io/providers/pocket-id/pocketid",
+    "owner": "pocket-id",
+    "repo": "terraform-provider-pocketid",
+    "rev": "v3.1.0",
+    "spdx": "MIT",
+    "vendorHash": "sha256-dX3VW+4k/4A++qU3Z48jKQzxXYZyKZineTdXFNHWyzQ="
+  },
   "poseidon_ct": {
     "hash": "sha256-Y0hBXxd9Ll5DY6hljZlI2QpTM/lWBZomQ47iAHbNuAs=",
     "homepage": "https://registry.terraform.io/providers/poseidon/ct",
