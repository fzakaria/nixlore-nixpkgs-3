From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docs/release-notes: amend changes for surrealdb
Date: Tue, 29 Dec 2026 21:33:22 +0000
Message-ID: <609135.patch.8bebe5e1df64@nixpkgs.nixlore.dev>
In-Reply-To: <609135@nixpkgs.nixlore.dev>
References: <609135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609135/commits/8bebe5e1df64c781e1ae298a2ac1384385bdaa13
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229213322.RQixdbqgpFHpM_OPon1EnppP13zjtOLztFZJmlVlv80@z>

* mention surrealdb uses surrealkv as backend
* drop surrealdb-surrealkv
* drop surrealdb-rocksdb

Related to:
  https://github.com/NixOS/nixpkgs/pull/584181#issuecomment-8198803364
---
 doc/release-notes/rl-2705.section.md | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 18d0f1728e45..fefce96a7644 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -22,16 +22,10 @@
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
   The `cudaSupport` and `cudaPackages` arguments have been removed, as CUDA is no longer needed at build time.
 
-- `surrealdb`: Upstream has dropped support for `rocksdb` (and other KV stores) in favor of `surrealkv`
-  as part of `4.0.0` release. `4.x` will automatically migrate alternative KV store at startup.
-
-  To allow for a transition period and give users time to backup any data before migrating, `surrealdb`
-  and `surrealdb-surrealkv` versions will diverge. `surrealdb` will follow the `3.x` maintenance release line, while
-  `surrealdb-surrealkv` will follow the latest release from upstream. Refer to upstream documentation:
-  * [SurrealDB 4.0](https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser)
-  * [3.x to 4.0](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x)
-  * [Opting in to the upgrade](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x#opting-in-to-the-upgrade)
-  * [Moving a RocksDB database to SurrealKV](https://surrealdb.com/docs/manage/self-hosted/deployment-models#moving-a-rocksdb-database-to-surrealkv)
+- `surrealdb` defaults to surrealkv as backend. `4.x` and later release lines no longer support `rocksdb`. Additionally, the following packages
+  have been dropped:
+  * `surrealdb-surrealkv`
+  * `surrealdb-rocksdb`
 
 - `thaw` has been updated to [3.0.1](https://github.com/thaw-app/Thaw/releases/tag/3.0.1) and now requires Apple silicon and macOS 27 or later.
   On macOS 26, use `thaw_2` to stay on Thaw 2.1.0.
