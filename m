From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rebase to master
Date: Sat, 19 Jan 2019 13:14:53 +0000
Message-ID: <54319.patch.9e8f256c12ef@nixpkgs.nixlore.dev>
In-Reply-To: <54319@nixpkgs.nixlore.dev>
References: <54319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54319/commits/9e8f256c12ef007c56d9649405f01875f582efbc
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/packages.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index d6e86005d27f..ba3da25bc16b 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -1,30 +1,30 @@
 self: super: {
 
-    pg_repack = super.callPackage ./pg_repack { };
+    pg_repack = super.callPackage ./ext/pg_repack.nix { };
 
-    pg_similarity = super.callPackage ./pg_similarity { };
+    pg_similarity = super.callPackage ./ext/pg_similarity.nix { };
 
-    pgroonga = super.callPackage ./pgroonga { };
+    pgroonga = super.callPackage ./ext/pgroonga.nix { };
 
-    plv8 = super.callPackage ./plv8 {
+    plv8 = super.callPackage ./ext/plv8.nix {
         v8 = super.callPackage ../../../development/libraries/v8/plv8_6_x.nix {
             python = self.python2;
         };
     };
 
-    pgjwt = super.callPackage ./pgjwt { };
+    pgjwt = super.callPackage ./ext/pgjwt.nix { };
 
-    cstore_fdw = super.callPackage ./cstore_fdw { };
+    cstore_fdw = super.callPackage ./ext/cstore_fdw.nix { };
 
-    pg_hll = super.callPackage ./pg_hll { };
+    pg_hll = super.callPackage ./ext/pg_hll.nix { };
 
-    pg_cron = super.callPackage ./pg_cron { };
+    pg_cron = super.callPackage ./ext/pg_cron.nix { };
 
-    pg_topn = super.callPackage ./topn { };
+    pg_topn = super.callPackage ./ext/pg_topn.nix { };
 
-    pgtap = super.callPackage ./pgtap { };
+    pgtap = super.callPackage ./ext/pgtap.nix { };
 
-    timescaledb = super.callPackage ./timescaledb { };
+    timescaledb = super.callPackage ./ext/timescaledb.nix { };
 
-    tsearch_extras = super.callPackage ./tsearch_extras { };
+    tsearch_extras = super.callPackage ./ext/tsearch_extras.nix { };
 }
\ No newline at end of file
