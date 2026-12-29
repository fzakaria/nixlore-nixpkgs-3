From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/release-note: add notable change re: surrealdb and surrealdb-surrealkv
Date: Tue, 29 Dec 2026 21:31:17 +0000
Message-ID: <609133.patch.e59041a685a5@nixpkgs.nixlore.dev>
In-Reply-To: <609133@nixpkgs.nixlore.dev>
References: <609133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609133/commits/e59041a685a55c1bc8d2aa5e14521093749089bc
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* upstream has removed support for `rocksdb` starting with `4.x` release
  line (see: https://surrealdb.com/releases/4.0)
* explain reason for divergence in versions between surrealdb and surrealdb-surrealkv

Related to:
  https://github.com/NixOS/nixpkgs/pull/584181#issuecomment-8198803364

Not-cherry-picked-because: needed to amend release 26.11 release notes
---
 doc/release-notes/rl-2611.section.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index da0bdf96f9e7..30e7c2c57430 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -163,6 +163,17 @@
 
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
+- `surrealdb`: Upstream has dropped support for `rocksdb` (and other KV stores) in favor of `surrealkv`
+  as part of `4.0.0` release. `4.x` will automatically migrate alternative KV store at startup.
+
+  To allow for a transition period and give users time to backup any data before migrating, `surrealdb`
+  and `surrealdb-surrealkv` versions will diverge. `surrealdb` will follow the `3.x` maintenance release line, while
+  `surrealdb-surrealkv` will follow the latest release from upstream. Refer to upstream documentation:
+  * [SurrealDB 4.0](https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser)
+  * [3.x to 4.0](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x)
+  * [Opting in to the upgrade](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x#opting-in-to-the-upgrade)
+  * [Moving a RocksDB database to SurrealKV](https://surrealdb.com/docs/manage/self-hosted/deployment-models#moving-a-rocksdb-database-to-surrealkv)
+
 - `logseq` has been updated to version 1.0.0, which upstream renamed to `logseq-og`. Due to the rename, the config directory moved to `$HOME/.logseq-og`. Users will need to point `logseq-og` to their Markdown files again, or move `$HOME/.logseq` to the new config location.
 
 - `amtterm` has been updated to 1.8. `amtterm` and `amtider` now connect with TLS on port 16995 by default, and verify the certificate only when given `-C <cacert>`. Use `-P` to connect without TLS on port 16994 as before, for AMT that doesn't have TLS configured. AMT accepts only TLS from CSME 16.1 on. `amttool` no longer verifies certificates for HTTPS connections.
