From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc/release-notes: mention pulumi-bin dropping equinix-metal
Date: Mon, 07 Sep 2026 15:06:22 +0000
Message-ID: <560914.patch.319edbb1352b@nixpkgs.nixlore.dev>
In-Reply-To: <560914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914/commits/319edbb1352b95b932dd7f82b4a6e0fa85963cdd
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 doc/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index bc2195741435..ade92a223736 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -46,6 +46,10 @@
 
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
+- `pulumi-bin` no longer bundles the `equinix-metal` plugin, which has been archived upstream since 2021 in favour of [pulumi-equinix](https://github.com/equinix/pulumi-equinix).
+  It can still be installed manually with `pulumi plugin install resource equinix-metal 3.2.1`.
+  Bundled plugins now follow the versions listed in the [Pulumi registry](https://www.pulumi.com/registry/).
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - `terraform-providers.trozz_pocketid` has been replaced by `terraform-providers.pocket-id_pocketid`, since the provider has migrated to the `pocket-id/pocketid` registry address.
