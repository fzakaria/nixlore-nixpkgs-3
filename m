From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgvector: 0.8.7 -> 1.0.0
Date: Wed, 16 Dec 2026 18:56:40 +0000
Message-ID: <603188.r6378117083@nixpkgs.nixlore.dev>
In-Reply-To: <603188@nixpkgs.nixlore.dev>
References: <603188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603188#pullrequestreview-6378117083
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Optional, not blocking: pgvector has no `passthru.tests`, so nixpkgs-update only checks that it builds. A small `postgresqlTestExtension` like the one below would let future bumps (e.g. this major one) exercise HNSW/IVFFlat indexes and the distance operators. It passes for PG 15–19 on x86_64-linux and aarch64-linux; `postgresqlTestHook` is Linux-only, so it doesn't run on darwin.

pgvector.nix diff
```diff
diff --git a/pkgs/servers/sql/postgresql/ext/pgvector.nix b/pkgs/servers/sql/postgresql/ext/pgvector.nix
index 0d9ae1f3c70a..ee1313cee31f 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvector.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvector.nix
@@ -3,6 +3,7 @@
   lib,
   postgresql,
   postgresqlBuildExtension,
+  postgresqlTestExtension,
 }:
 
 postgresqlBuildExtension (finalAttrs: {
@@ -16,6 +17,92 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-2Sg2nO76JnVFho3TVLmmLsHKCB4uZh7+FlL1Otw+kyw=";
   };
 
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    sql = ''
+      CREATE EXTENSION vector;
+      CREATE TABLE items (id int PRIMARY KEY, embedding vector(3), half halfvec(3));
+      INSERT INTO items
+        SELECT i, ARRAY[i, i + 1, i + 2], ARRAY[i, i + 1, i + 2] FROM generate_series(1, 1000) i;
+      CREATE INDEX ON items USING hnsw (embedding vector_l2_ops);
+      CREATE INDEX ON items USING hnsw (half halfvec_l2_ops);
+      CREATE TABLE dirs (id int PRIMARY KEY, embedding vector(2));
+      INSERT INTO dirs VALUES (1, '[1,0]'), (2, '[0,1]'), (3, '[-1,0]'), (4, '[1,1]');
+      CREATE INDEX ON dirs USING ivfflat (embedding vector_cosine_ops) WITH (lists = 2);
+      SET enable_seqscan = off;
+      SET ivfflat.probes = 2;
+      CREATE TABLE dimension_mismatch (rejected bool);
+      DO $$ BEGIN
+        PERFORM '[1,2]'::vector <-> '[1,2,3]'::vector;
+        INSERT INTO dimension_mismatch VALUES (false);
+      EXCEPTION WHEN data_exception THEN
+        INSERT INTO dimension_mismatch VALUES (true);
+      END $$;
+    '';
+    asserts = [
+      {
+        query = "SELECT id FROM items ORDER BY embedding <-> '[3,4,5]' LIMIT 1";
+        expected = "3";
+        description = "HNSW L2 index returns the nearest neighbour";
+      }
+      {
+        query = "SELECT count(*) FROM (SELECT id FROM items ORDER BY embedding <-> '[500,501,502]' LIMIT 50) s";
+        expected = "50";
+        description = "HNSW L2 index returns the full LIMIT";
+      }
+      {
+        query = "SELECT id FROM items ORDER BY half <-> '[10,11,12]' LIMIT 1";
+        expected = "10";
+        description = "HNSW halfvec index returns the nearest neighbour";
+      }
+      {
+        query = "SELECT id FROM dirs ORDER BY embedding <=> '[2,0.1]' LIMIT 1";
+        expected = "1";
+        description = "IVFFlat cosine index returns the closest direction";
+      }
+      {
+        query = "SELECT id FROM dirs ORDER BY embedding <=> '[1,0]' DESC LIMIT 1";
+        expected = "3";
+        description = "cosine distance ranks the opposite direction last";
+      }
+      {
+        query = "SELECT '[1,1]'::vector <-> '[4,5]'::vector";
+        expected = "5";
+        description = "vector L2 distance";
+      }
+      {
+        query = "SELECT '[1,2,3]'::vector <#> '[4,5,6]'::vector";
+        expected = "-32";
+        description = "vector negative inner product";
+      }
+      {
+        query = "SELECT '[1,1]'::halfvec <-> '[4,5]'::halfvec";
+        expected = "5";
+        description = "halfvec L2 distance";
+      }
+      {
+        query = "SELECT '{1:3,3:4}/3'::sparsevec <-> '{}/3'::sparsevec";
+        expected = "5";
+        description = "sparsevec L2 distance";
+      }
+      {
+        query = "SELECT '101'::bit(3) <~> '111'::bit(3)";
+        expected = "1";
+        description = "bit Hamming distance";
+      }
+      {
+        query = "SELECT ('[0,0]'::vector <=> '[1,1]'::vector)::text";
+        expected = "'NaN'";
+        description = "cosine distance to a zero vector is NaN";
+      }
+      {
+        query = "SELECT rejected FROM dimension_mismatch";
+        expected = "true";
+        description = "vectors of different dimensions are rejected";
+      }
+    ];
+  };
+
   meta = {
     description = "Open-source vector similarity search for PostgreSQL";
     homepage = "https://github.com/pgvector/pgvector";
```
