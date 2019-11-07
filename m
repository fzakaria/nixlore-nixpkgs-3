From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite-replication: fix build + CVE-2019-16168
Date: Thu, 07 Nov 2019 22:01:02 +0000
Message-ID: <73002.patch.3fe30616982e@nixpkgs.nixlore.dev>
In-Reply-To: <73002@nixpkgs.nixlore.dev>
References: <73002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73002/commits/3fe30616982e432389d93e02fc0cc9f7c4278799
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE fix in #71695 broke this package, as it's an older
version and additionaly disables amalgamation.

The supplied patch is modified minimally to fit this version (slight
line number change for analyze.c).

The fix was verified using
https://www.sqlite.org/src/info/e4598ecbdd18bd82945f6029013296690e719a62
as for the previous fix.
---
 .../sqlite/CVE-2019-16168_3_27_backport.patch | 70 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 +++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/libraries/sqlite/CVE-2019-16168_3_27_backport.patch

diff --git a/pkgs/development/libraries/sqlite/CVE-2019-16168_3_27_backport.patch b/pkgs/development/libraries/sqlite/CVE-2019-16168_3_27_backport.patch
new file mode 100644
index 000000000000..b5bcee75333c
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/CVE-2019-16168_3_27_backport.patch
@@ -0,0 +1,70 @@
+This is a backport of https://www.sqlite.org/src/vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b
+with a tiny adjustment for 3.27.2 for the sqlite-replication package.
+
+Index: src/analyze.c
+==================================================================
+--- src/analyze.c
++++ src/analyze.c
+@@ -1495,11 +1495,13 @@
+     pIndex->noSkipScan = 0;
+     while( z[0] ){
+       if( sqlite3_strglob("unordered*", z)==0 ){
+         pIndex->bUnordered = 1;
+       }else if( sqlite3_strglob("sz=[0-9]*", z)==0 ){
+-        pIndex->szIdxRow = sqlite3LogEst(sqlite3Atoi(z+3));
++        int sz = sqlite3Atoi(z+3);
++        if( sz<2 ) sz = 2;
++        pIndex->szIdxRow = sqlite3LogEst(sz);
+       }else if( sqlite3_strglob("noskipscan*", z)==0 ){
+         pIndex->noSkipScan = 1;
+       }
+ #ifdef SQLITE_ENABLE_COSTMULT
+       else if( sqlite3_strglob("costmult=[0-9]*",z)==0 ){
+
+Index: src/where.c
+==================================================================
+--- src/where.c
++++ src/where.c
+@@ -2668,10 +2668,11 @@
+
+     /* Set rCostIdx to the cost of visiting selected rows in index. Add
+     ** it to pNew->rRun, which is currently set to the cost of the index
+     ** seek only. Then, if this is a non-covering index, add the cost of
+     ** visiting the rows in the main table.  */
++    assert( pSrc->pTab->szTabRow>0 );
+     rCostIdx = pNew->nOut + 1 + (15*pProbe->szIdxRow)/pSrc->pTab->szTabRow;
+     pNew->rRun = sqlite3LogEstAdd(rLogSize, rCostIdx);
+     if( (pNew->wsFlags & (WHERE_IDX_ONLY|WHERE_IPK))==0 ){
+       pNew->rRun = sqlite3LogEstAdd(pNew->rRun, pNew->nOut + 16);
+     }
+
+Index: test/analyzeC.test
+==================================================================
+--- test/analyzeC.test
++++ test/analyzeC.test
+@@ -129,10 +129,24 @@
+ } {6}
+ do_execsql_test 4.3 {
+   EXPLAIN QUERY PLAN
+   SELECT count(a) FROM t1;
+ } {/.*INDEX t1ca.*/}
++
++# 2019-08-15.
++# Ticket https://www.sqlite.org/src/tktview/e4598ecbdd18bd82945f602901
++# The sz=N parameter in the sqlite_stat1 table needs to have a value of
++# 2 or more to avoid a division by zero in the query planner.
++#
++do_execsql_test 4.4 {
++  DROP TABLE IF EXISTS t44;
++  CREATE TABLE t44(a PRIMARY KEY);
++  INSERT INTO sqlite_stat1 VALUES('t44',null,'sz=0');
++  ANALYZE sqlite_master;
++  SELECT 0 FROM t44 WHERE a IN(1,2,3);
++} {}
++
+
+
+ # The sz=NNN parameter works even if there is other extraneous text
+ # in the sqlite_stat1.stat column.
+ #
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f614f8e87f99..175a7e521f95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13677,6 +13677,14 @@ in
       echo "D 2019-03-09T15:45:46" > manifest
       echo -n "8250984a368079bb1838d48d99f8c1a6282e00bc" > manifest.uuid
     '';
+
+    patchFlags = "-p0";
+    patches = [
+      # Fixes CVE-2019-16168 for non-amalgamated 3.27.2 as the other patch used
+      # within the sqlite package itself does not apply here.
+      ../development/libraries/sqlite/CVE-2019-16168_3_27_backport.patch
+    ];
+
   });
 
   dqlite = callPackage ../development/libraries/dqlite { };
