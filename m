From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-replication: fix build + CVE-2019-16168
Date: Thu, 07 Nov 2019 22:10:51 +0000
Message-ID: <73002.c551289732@nixpkgs.nixlore.dev>
In-Reply-To: <73002@nixpkgs.nixlore.dev>
References: <73002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73002#issuecomment-551289732
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ease review, a diff of the original vs modified patch:

```
--- vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b	2019-11-07 23:09:05.442763233 +0100
+++ cve_2019_16168_327_backport.patch	2019-11-07 22:48:12.912811831 +0100
@@ -1,8 +1,11 @@
+This is a backport of https://www.sqlite.org/src/vpatch?from=4f5b2d938194fab7&to=98357d8c1263920b
+with a tiny adjustment for 3.27.2 for the sqlite-replication package.
+
 Index: src/analyze.c
 ==================================================================
 --- src/analyze.c
 +++ src/analyze.c
-@@ -1448,11 +1448,13 @@
+@@ -1495,11 +1495,13 @@
      pIndex->noSkipScan = 0;
      while( z[0] ){
        if( sqlite3_strglob("unordered*", z)==0 ){
```
