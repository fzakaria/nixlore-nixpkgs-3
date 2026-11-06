From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/release-note: add notable change re: `surrealdb` and `surrealdb-surrealkv`
Date: Fri, 06 Nov 2026 22:18:39 +0000
Message-ID: <584181.patch.c8ae524ea820@nixpkgs.nixlore.dev>
In-Reply-To: <584181@nixpkgs.nixlore.dev>
References: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181/commits/c8ae524ea820dff628c717375ea1c76a349a56c5
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* upstream has removed support for `rocksdb` starting with `4.x` release
  line (see: https://surrealdb.com/releases/4.0)
* explain reason for divergence in versions between surrealdb and surrealdb-surrealkv
---
 doc/release-notes/rl-2611.section.md | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 6e96ac1d0c23..480c67246f0d 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -525,6 +525,17 @@
 
 - `whisparr` is now an alias for `whisparr_2`, and `whisparr_3` is now available.
 
+- `surrealdb`: Upstream has dropped support for `rocksdb` (and other KV stores) in favor of `surrealkv`
+  as part of `4.0.0` release. `4.x` will automatically migrate alternative KV store at startup.
+
+  To allow for a transition period and give users time to backup any data before migrating, `surrealdb`
+  and `surrealdb-surrealkv` versions will diverge. `surrealdb` will follow the `3.x` release line, while
+  `surrealdb-surrealkv` will follow the latest release from upstream. Refer to upstream documentation:
+  * [SurrealDB 4.0](https://surrealdb.com/releases/4.0#4-0-0--one-storage-engine-from-server-to-browser)
+  * [3.x to 4.0](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x)
+  * [Opting in to the upgrade](https://surrealdb.com/docs/build/migrating/from-old-surrealdb-versions/3x-to-4x#opting-in-to-the-upgrade)
+  * [Moving a RocksDB database to SurrealKV](https://surrealdb.com/docs/manage/self-hosted/deployment-models#moving-a-rocksdb-database-to-surrealkv)
+
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
 - `nextpnr` introduced support for the nexus and gatemate architectures. Building support for each individual architecture can be configured using the package parameters.
