From: "Robin Weber" <weber@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] _3code: 0.6.3 -> 0.8.4
Date: Wed, 22 Jul 2026 20:45:17 +0000
Message-ID: <544676.patch.b174cdc07915@nixpkgs.nixlore.dev>
In-Reply-To: <544676@nixpkgs.nixlore.dev>
References: <544676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544676/commits/b174cdc079152f88b2025786f07f079e779d315e
X-GitHub-Login: rvveber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722204517.IACiT2pFG50xXodDf6CL-4TOjRazUsOqnwtUnZaGjlQ@z>

https://github.com/capocasa/3code/releases/tag/0.8.4
https://github.com/capocasa/3code/compare/0.6.3...0.8.4

Match all library revisions to the release's nimble.lock, including the
new zippy and ws dependencies. Keep using the Nixpkgs Nim compiler.

Verified with a sandboxed x86_64-linux build, versionCheckHook, --version
and --help in an empty environment, and evaluation for both Linux
architectures. All 18 upstream web-helper tests pass when run on the
host with its system certificate store; the full test suite was not run.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/_3/_3code/lock.json   | 74 ++++++++++++++++++++----------
 pkgs/by-name/_3/_3code/package.nix |  5 +-
 2 files changed, 52 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/_3/_3code/lock.json b/pkgs/by-name/_3/_3code/lock.json
index 8f066b278a9b..378eb57f3553 100644
--- a/pkgs/by-name/_3/_3code/lock.json
+++ b/pkgs/by-name/_3/_3code/lock.json
@@ -2,11 +2,11 @@
   "depends": [
     {
       "method": "fetchzip",
-      "path": "/nix/store/wipl0xfnpsp2nywq9wgfh1avglnhdf6c-source",
-      "rev": "95126b6d3444275a7dac6a515a335c39decf1d2a",
-      "sha256": "0ndrds3q2slk5s2b65isw9if5yrdiq3m2jpjpwx1h37zw8g9n4r1",
-      "url": "https://github.com/capocasa/streamhttp/archive/95126b6d3444275a7dac6a515a335c39decf1d2a.tar.gz",
-      "ref": "0.4.5",
+      "path": "/nix/store/a4dwzp7sfx9dicw1xlv9z46jzjbyn2pk-source",
+      "rev": "ca7734f9d0cdff7eb37576fd17ec2189c26315c4",
+      "sha256": "18jqd0nvps1y34gl2y1kypq25ic047xkidhadwpr4dg363bhkm10",
+      "url": "https://github.com/capocasa/streamhttp/archive/ca7734f9d0cdff7eb37576fd17ec2189c26315c4.tar.gz",
+      "ref": "ca7734f9d0cdff7eb37576fd17ec2189c26315c4",
       "packages": [
         "streamhttp"
       ],
@@ -14,11 +14,11 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/qlg5baclh72lix1i4k1r4rpkf6vsi8ad-source",
-      "rev": "9b605586455c9d5ae3c7abb19594233d3c1f0a22",
-      "sha256": "11276af0ld9nya4k4il4ykv48l315ahlp459iiacm6iplf8i6rlk",
-      "url": "https://github.com/capocasa/ttty/archive/9b605586455c9d5ae3c7abb19594233d3c1f0a22.tar.gz",
-      "ref": "0.5.0",
+      "path": "/nix/store/cbd4311bjyr1rxk78viwwhmbs2x2wx60-source",
+      "rev": "455c4f67989a65bb8f36e62e5b330ee05dc51979",
+      "sha256": "09928ah2cikqkmk9nl7m3l7wvnanjfdn0p0bldx2lpbfm5b8wdls",
+      "url": "https://github.com/capocasa/ttty/archive/455c4f67989a65bb8f36e62e5b330ee05dc51979.tar.gz",
+      "ref": "455c4f67989a65bb8f36e62e5b330ee05dc51979",
       "packages": [
         "ttty"
       ],
@@ -26,11 +26,11 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/wb2x78l0bcjax6mzh6kc0ir7081hwsqp-source",
-      "rev": "15c5e25e2a49a924bc97647481ff50125bba2c76",
-      "sha256": "13s6mmsy5ah4sjpcl53x0qd8szc040s4nd47kszqyj1qxy340j6j",
-      "url": "https://github.com/nitely/nim-unicodedb/archive/15c5e25e2a49a924bc97647481ff50125bba2c76.tar.gz",
-      "ref": "v0.13.0",
+      "path": "/nix/store/gxdmxzyyhmfyvybmhq6g1b1wgs7iy7an-source",
+      "rev": "b70aac15a3fdc7647997bd6cd10bccd8b2c00e54",
+      "sha256": "00z5z1m14gw266ld7yy3gvnm08d1kgij66cg4h76yllkc1k1xk0s",
+      "url": "https://github.com/nitely/nim-unicodedb/archive/b70aac15a3fdc7647997bd6cd10bccd8b2c00e54.tar.gz",
+      "ref": "b70aac15a3fdc7647997bd6cd10bccd8b2c00e54",
       "packages": [
         "unicodedb"
       ],
@@ -38,11 +38,11 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/lnn67d58562iqs07bqd6jl39pyd6vqmy-source",
-      "rev": "8faea8ec0e2f2895ad63990c151737170ec3acbf",
-      "sha256": "02djidar4vq2w2i8g4bkpzpy22yhl2jchg2a7xfn766j8fwvmf4a",
-      "url": "https://github.com/capocasa/tinotify/archive/8faea8ec0e2f2895ad63990c151737170ec3acbf.tar.gz",
-      "ref": "0.1.4",
+      "path": "/nix/store/2712wvhsvd7481az2r19j6b05qykfkzq-source",
+      "rev": "eea495daf0bc304698423d2022c0e33495dc22fc",
+      "sha256": "1g42cz64zy3kvsrfin6hs2kvlg3q311317pgb53dxb11hr3zjsmx",
+      "url": "https://github.com/capocasa/tinotify/archive/eea495daf0bc304698423d2022c0e33495dc22fc.tar.gz",
+      "ref": "eea495daf0bc304698423d2022c0e33495dc22fc",
       "packages": [
         "tinotify"
       ],
@@ -50,11 +50,11 @@
     },
     {
       "method": "fetchzip",
-      "path": "/nix/store/7w06yc1v0sc17ji10akyrxbin0p24sqm-source",
-      "rev": "dd978ee9cfa4c8abbb3b84ae34c5e70d3244a636",
-      "sha256": "1czf3har3c759hhpihcfki36q5m1ixzf72zf0jgf2mn2kyrq20ml",
-      "url": "https://github.com/capocasa/sandwall/archive/dd978ee9cfa4c8abbb3b84ae34c5e70d3244a636.tar.gz",
-      "ref": "0.5.6",
+      "path": "/nix/store/x7xjwvkdj2v6a9afsg051852srd92mcd-source",
+      "rev": "bcb0ed1121a9e1b8ec9c11e1a888814af8c3ecfe",
+      "sha256": "0vbqh83rhlzxskk7ihmirqz2ksls8ls2aw6i20dy9swl2wk7x6i9",
+      "url": "https://github.com/capocasa/sandwall/archive/bcb0ed1121a9e1b8ec9c11e1a888814af8c3ecfe.tar.gz",
+      "ref": "bcb0ed1121a9e1b8ec9c11e1a888814af8c3ecfe",
       "packages": [
         "sandwall"
       ],
@@ -83,6 +83,30 @@
         "x11"
       ],
       "srcDir": ""
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/qh35fnzjzb4njfqjicnmf35hwja3l8hd-source",
+      "rev": "cd562ba43ae8904a4d1ba55611b8a521ef4a179e",
+      "sha256": "1gz2c7v4hz5fzvnn7jw5x86gakxf2r8mcsicwcnn6iykx083y8hi",
+      "url": "https://github.com/guzba/zippy/archive/cd562ba43ae8904a4d1ba55611b8a521ef4a179e.tar.gz",
+      "ref": "cd562ba43ae8904a4d1ba55611b8a521ef4a179e",
+      "packages": [
+        "zippy"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/h214k8m5qdw6ajh45f2wjzld856qcvc6-source",
+      "rev": "c9c0c7b51e2e83cc9305a895a0b144a297b4bea8",
+      "sha256": "0x1jahhx0wcfay79v0xqddyadf5ckcilhv25cq1g6rarshcg1zvd",
+      "url": "https://github.com/treeform/ws/archive/c9c0c7b51e2e83cc9305a895a0b144a297b4bea8.tar.gz",
+      "ref": "c9c0c7b51e2e83cc9305a895a0b144a297b4bea8",
+      "packages": [
+        "ws"
+      ],
+      "srcDir": "src"
     }
   ]
 }
diff --git a/pkgs/by-name/_3/_3code/package.nix b/pkgs/by-name/_3/_3code/package.nix
index ffd23ed836a4..0f007e837885 100644
--- a/pkgs/by-name/_3/_3code/package.nix
+++ b/pkgs/by-name/_3/_3code/package.nix
@@ -10,15 +10,16 @@
 
 buildNimPackage (finalAttrs: {
   pname = "3code";
-  version = "0.6.3";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "capocasa";
     repo = "3code";
     tag = finalAttrs.version;
-    hash = "sha256-AUJH7BKa5a6ApCj2cxth9wJbZjfjl2ISdd6BnJzf+jA=";
+    hash = "sha256-hTC8Yc4+d3zUs5p34qIu1P3HMvIHdzyIvjhTc1cvvo4=";
   };
 
+  # Match the dependency revisions in upstream's nimble.lock.
   lockFile = ./lock.json;
 
   buildInputs = [ openssl ];
