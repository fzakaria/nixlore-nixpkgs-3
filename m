From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] doc/rl-2705: mention the zitadel 4 upgrade
Date: Thu, 31 Dec 2026 20:53:51 +0000
Message-ID: <609953.patch.d92b0dbfb0d1@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/d92b0dbfb0d1558e8f833d28a80f5dc1b4637455
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 doc/release-notes/rl-2705.section.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..d6e19c815376 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -51,6 +51,13 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `zitadel` has been updated from 2.71.7 to [4.23.2](https://github.com/zitadel/zitadel/releases/tag/v4.23.2), across two major versions.
+  Back up the database before upgrading: ZITADEL migrates it when it starts, and the migration cannot be undone.
+  Upstream supports the upgrade from 2.71 to 4.x only by way of 3.4.x, which is not packaged.
+  The package carries a patch that lets a database created by 2.71 migrate directly.
+  CockroachDB is no longer supported, and the license is now AGPL-3.0-only.
+  The Login V2 application, which new instances use by default, is packaged separately as `zitadel-login`.
+
 - `rea` has been updated from 7.1.0 to 7.2.0. The `--filter-output` option now requires decimal slice bounds, and several tools return different result schemas. See the [upstream release notes](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0) for migration details.
 
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
