From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: fixing cve patch name
Date: Thu, 07 Nov 2019 23:29:04 +0000
Message-ID: <73008.patch.40de607953a7@nixpkgs.nixlore.dev>
In-Reply-To: <73008@nixpkgs.nixlore.dev>
References: <73008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73008/commits/40de607953a7291ce6bac3d388551597598141cb
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make vulnix and similar tooling recognize the patch
correctly.
---
 .../libraries/sqlite/CVE-2019-16168.patch     | 26 +++++++++++++++++++
 .../libraries/sqlite/cve_2019_16168.patch     | 26 -------------------
 pkgs/development/libraries/sqlite/default.nix |  2 +-
 3 files changed, 27 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/libraries/sqlite/CVE-2019-16168.patch
 delete mode 100644 pkgs/development/libraries/sqlite/cve_2019_16168.patch

diff --git a/pkgs/development/libraries/sqlite/CVE-2019-16168.patch b/pkgs/development/libraries/sqlite/CVE-2019-16168.patch
new file mode 100644
index 000000000000..17a9d5a16b3a
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/CVE-2019-16168.patch
@@ -0,0 +1,26 @@
+This fix is based on https://www.sqlite.org/src/vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b
+and is adapted to the "amalgamated" source release.
+
+It addresses https://nvd.nist.gov/vuln/detail/CVE-2019-16168
+
+--- a/sqlite3.c	2019-07-10 20:07:04.000000000 +0200
++++ b/sqlite3.c	2019-10-17 13:51:00.899376230 +0200
+@@ -105933,7 +105933,9 @@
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
+@@ -143260,6 +143262,7 @@
+     ** it to pNew->rRun, which is currently set to the cost of the index
+     ** seek only. Then, if this is a non-covering index, add the cost of
+     ** visiting the rows in the main table.  */
++    assert( pSrc->pTab->szTabRow>0 );
+     rCostIdx = pNew->nOut + 1 + (15*pProbe->szIdxRow)/pSrc->pTab->szTabRow;
+     pNew->rRun = sqlite3LogEstAdd(rLogSize, rCostIdx);
+     if( (pNew->wsFlags & (WHERE_IDX_ONLY|WHERE_IPK))==0 ){
diff --git a/pkgs/development/libraries/sqlite/cve_2019_16168.patch b/pkgs/development/libraries/sqlite/cve_2019_16168.patch
deleted file mode 100644
index 17a9d5a16b3a..000000000000
--- a/pkgs/development/libraries/sqlite/cve_2019_16168.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-This fix is based on https://www.sqlite.org/src/vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b
-and is adapted to the "amalgamated" source release.
-
-It addresses https://nvd.nist.gov/vuln/detail/CVE-2019-16168
-
---- a/sqlite3.c	2019-07-10 20:07:04.000000000 +0200
-+++ b/sqlite3.c	2019-10-17 13:51:00.899376230 +0200
-@@ -105933,7 +105933,9 @@
-       if( sqlite3_strglob("unordered*", z)==0 ){
-         pIndex->bUnordered = 1;
-       }else if( sqlite3_strglob("sz=[0-9]*", z)==0 ){
--        pIndex->szIdxRow = sqlite3LogEst(sqlite3Atoi(z+3));
-+        int sz = sqlite3Atoi(z+3);
-+        if( sz<2 ) sz = 2;
-+        pIndex->szIdxRow = sqlite3LogEst(sz);
-       }else if( sqlite3_strglob("noskipscan*", z)==0 ){
-         pIndex->noSkipScan = 1;
-       }
-@@ -143260,6 +143262,7 @@
-     ** it to pNew->rRun, which is currently set to the cost of the index
-     ** seek only. Then, if this is a non-covering index, add the cost of
-     ** visiting the rows in the main table.  */
-+    assert( pSrc->pTab->szTabRow>0 );
-     rCostIdx = pNew->nOut + 1 + (15*pProbe->szIdxRow)/pSrc->pTab->szTabRow;
-     pNew->rRun = sqlite3LogEstAdd(rLogSize, rCostIdx);
-     if( (pNew->wsFlags & (WHERE_IDX_ONLY|WHERE_IPK))==0 ){
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index b00cac66a279..4098cac4393c 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   patches = [
     # CVE-2019-16168: backported patch for a division by zero caused crash
     # Once we can upgrade to >= 3.30 this should be removed.
-    ./cve_2019_16168.patch
+    ./CVE-2019-16168.patch
   ];
 
   configureFlags = [ "--enable-threadsafe" ] ++ optional interactive "--enable-readline";
