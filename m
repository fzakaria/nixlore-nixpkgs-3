From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/release-note: add notable change re: `surrealdb` and `surrealdb-surrealkv`
Date: Fri, 06 Nov 2026 22:18:39 +0000
Message-ID: <584181.patch.01b0dc5afd09@nixpkgs.nixlore.dev>
In-Reply-To: <584181@nixpkgs.nixlore.dev>
References: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181/commits/01b0dc5afd09fd73e68f218bffaccfaa64adc7d4
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* upstream has removed support for `rocksdb` starting with `4.x` release
  line (see: https://surrealdb.com/releases/4.0)
* explain reason for divergence in versions between surrealdb and surrealdb-surrealkv
---
 doc/release-notes/rl-2705.section.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ed92d191b638..06ef92a62d49 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -22,6 +22,17 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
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
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
 
