From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trurl: 0.16.1 -> 0.16.2
Date: Thu, 17 Dec 2026 22:26:20 +0000
Message-ID: <603976.patch.940cabb50bd4@nixpkgs.nixlore.dev>
In-Reply-To: <603976@nixpkgs.nixlore.dev>
References: <603976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603976/commits/940cabb50bd47980190701e9da703187d68f62f3
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...build-constify-strchr-memchr-results.patch | 146 ----------
 pkgs/by-name/tr/trurl/package.nix             |  19 +-
 .../tr/trurl/tests-uppercase-hex.patch        | 260 ------------------
 3 files changed, 5 insertions(+), 420 deletions(-)
 delete mode 100644 pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch
 delete mode 100644 pkgs/by-name/tr/trurl/tests-uppercase-hex.patch

diff --git a/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch b/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch
deleted file mode 100644
index eb43174b2f28..000000000000
--- a/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch
+++ /dev/null
@@ -1,146 +0,0 @@
-From f081fc506e0e53f671f02ebac8b324f3fd421ee8 Mon Sep 17 00:00:00 2001
-From: Viktor Szakats <commit@vsz.me>
-Date: Sun, 1 Mar 2026 11:39:41 +0100
-Subject: [PATCH] build: constify `strchr()`/`memchr()` results
-
-To fix building with glibc-2.43.
-(also seen with gcc 16 on Fedora rawhide/f44)
-
-Also:
-- scope a variable while there.
-- fix altering the const format buffer on bad syntax.
-
-Reported-by: Gustavo Costa
-Fixes #430
-Reported-by: Michael Ablassmeier
-Fixes #431
-
-Closes #432
----
- trurl.c | 37 +++++++++++++++++++------------------
- 1 file changed, 19 insertions(+), 18 deletions(-)
-
-diff --git a/trurl.c b/trurl.c
-index b5a716c..d150a93 100644
---- a/trurl.c
-+++ b/trurl.c
-@@ -483,7 +483,7 @@ static void pathadd(struct option *o, const char *path)
- 
- static char *encodeassign(const char *query)
- {
--  char *p = strchr(query, '=');
-+  const char *p = strchr(query, '=');
-   char *urle;
-   if(p) {
-     /* URL encode the left and the right side of the '=' separately */
-@@ -600,7 +600,7 @@ static int getarg(struct option *o,
-     gap = false;
-   }
-   else if((flag[0] == '-') && (flag[1] == '-')) {
--    char *equals = strchr(&flag[2], '=');
-+    const char *equals = strchr(&flag[2], '=');
-     if(equals) {
-       arg = (char *)&equals[1];
-       gap = false;
-@@ -861,9 +861,10 @@ static void get(struct option *o, CURLU *uh)
-       else {
-         /* this is meant as a variable to output */
-         const char *start = ptr;
--        char *end;
--        char *cl;
-+        const char *end;
-+        const char *cl;
-         size_t vlen;
-+        size_t badlen = 0;
-         bool isquery = false;
-         bool queryall = false;
-         bool strict = false; /* strict mode, fail on URL decode problems */
-@@ -923,7 +924,7 @@ static void get(struct option *o, CURLU *uh)
-             else {
-               /* syntax error */
-               vlen = 0;
--              end[1] = '\0';
-+              badlen = end - start + 1;
-             }
-             break;
-           }
-@@ -938,7 +939,7 @@ static void get(struct option *o, CURLU *uh)
-                    queryall);
-         }
-         else if(!vlen)
--          errorf(o, ERROR_GET, "Bad --get syntax: %s", start);
-+          errorf(o, ERROR_GET, "Bad --get syntax: %.*s", (int)badlen, start);
-         else if(!strncmp(ptr, "url", vlen))
-           showurl(stream, o, mods, uh);
-         else {
-@@ -1022,7 +1023,7 @@ static void get(struct option *o, CURLU *uh)
- static const struct var *setone(CURLU *uh, const char *setline,
-                                 struct option *o)
- {
--  char *ptr = strchr(setline, '=');
-+  const char *ptr = strchr(setline, '=');
-   const struct var *v = NULL;
-   if(ptr && (ptr > setline)) {
-     size_t vlen = ptr - setline;
-@@ -1269,9 +1270,9 @@ static bool trim(struct option *o)
-           inslen--;
-       }
- 
--      for(i = 0 ; i < nqpairs; i++) {
--        char *q = qpairs[i].str;
--        char *sep = strchr(q, '=');
-+      for(i = 0; i < nqpairs; i++) {
-+        const char *q = qpairs[i].str;
-+        const char *sep = strchr(q, '=');
-         size_t qlen;
-         if(sep)
-           qlen = sep - q;
-@@ -1546,10 +1547,9 @@ static bool extractqpairs(CURLU *uh, struct option *o)
-   /* extract the query */
-   if(!curl_url_get(uh, CURLUPART_QUERY, &q, 0)) {
-     char *p = q;
--    char *amp;
-     while(*p) {
-       size_t len;
--      amp = strchr(p, o->qsep[0]);
-+      char *amp = strchr(p, o->qsep[0]);
-       if(!amp)
-         len = strlen(p);
-       else
-@@ -1684,7 +1684,7 @@ static char *canonical_path(const char *path)
- {
-   /* split the path per slash, URL decode + encode, then put together again */
-   size_t len = strlen(path);
--  char *sl;
-+  const char *sl;
-   char *dupe = NULL;
- 
-   do {
-@@ -1810,7 +1810,8 @@ static void singleurl(struct option *o,
-       size_t plen;
-       const char *w;
-       size_t wlen;
--      char *sep;
-+      const char *sep;
-+      char *sepw;
-       bool urlencode = true;
-       const struct var *v;
- 
-@@ -1852,10 +1853,10 @@ static void singleurl(struct option *o,
-         w = iinfo->ptr;
-       }
- 
--      sep = strchr(w, ' ');
--      if(sep) {
--        wlen = sep - w;
--        iinfo->ptr = sep + 1; /* next word is here */
-+      sepw = strchr(w, ' ');
-+      if(sepw) {
-+        wlen = sepw - w;
-+        iinfo->ptr = sepw + 1; /* next word is here */
-       }
-       else {
-         /* last word */
--- 
-2.54.0
-
diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index bd2e932fd697..5b91524f03f5 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -11,30 +11,21 @@
 
 stdenv.mkDerivation rec {
   pname = "trurl";
-  version = "0.16.1";
+  version = "0.16.2";
 
   src = fetchFromGitHub {
     owner = "curl";
     repo = "trurl";
     rev = "trurl-${version}";
-    hash = "sha256-VCMT4WgZ6LG7yiKaRy7KTgTkbACVXb4rw62lWnVAuP0=";
+    hash = "sha256-JzxSxHM72GaHTlTWCv1iEGNWA9F3hSd/L26vNYm1A9c=";
   };
 
   patches = [
-    # fix build w/ glibc-2.44
-    # https://github.com/curl/trurl/commit/6e1479cc3bdece8d9a7602e6f8f799305d5a5b7d, but rebased
-    ./0001-build-constify-strchr-memchr-results.patch
+    # version bump not included in the tag
     (fetchpatch {
-      url = "https://github.com/curl/trurl/commit/b3c2faf7ee519e4686248957ee079a2452741d61.patch";
-      hash = "sha256-khA77XHPVF+2Vn492UuPrhVAEUijRBA2P8lvPlKYSQM=";
+      url = "https://github.com/curl/trurl/commit/c51fb10c9335bd6f496890e5e14abbadc19f3617.patch";
+      hash = "sha256-yr8uFd0iQs5E/cDER+1BPLIsq+XjZ7xnggBfo6ESB0o=";
     })
-
-    (fetchpatch {
-      url = "https://github.com/curl/trurl/commit/f22a2c45956f35702e437fb83ac05376f1956ec5.patch";
-      hash = "sha256-7CkUs5tMk77WKc7SlgE2NslHtU5cViKSGhHj3IBlpWo=";
-    })
-    # https://github.com/curl/trurl/pull/441 + fix for more tests
-    ./tests-uppercase-hex.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch b/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch
deleted file mode 100644
index 5e8e61fa6f51..000000000000
--- a/pkgs/by-name/tr/trurl/tests-uppercase-hex.patch
+++ /dev/null
@@ -1,260 +0,0 @@
-diff --git a/tests.json b/tests.json
-index 891271c..c8606b0 100644
---- a/tests.json
-+++ b/tests.json
-@@ -473,12 +473,27 @@
-                 "https://example.com/#%2e%61%13%Fa"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "https://example.com/#.a%13%fa\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "--url",
-+                "https://example.com/#%2e%61%13%Fa"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "https://example.com/#.a%13%FA\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -749,12 +764,29 @@
-                 "query=user=me"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "https://curl.se/hello?user%3dme\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "--url",
-+                "https://curl.se/hello",
-+                "--set",
-+                "query=user=me"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "https://curl.se/hello?user%3Dme\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -2132,12 +2164,33 @@
-                 "query:=a&b&a%26b"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "http://localhost/ABC%5c%5c?a&b&a%26b\n",
-             "returncode": 0,
-             "stderr": ""
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "-s",
-+                "scheme:=http",
-+                "-s",
-+                "host:=localhost",
-+                "-s",
-+                "path:=/ABC%5C%5C",
-+                "-s",
-+                "query:=a&b&a%26b"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "http://localhost/ABC%5C%5C?a&b&a%26b\n",
-+            "returncode": 0,
-+            "stderr": ""
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -2811,12 +2864,26 @@
-                 "https://example.com/one/t%61o/%2F%42/"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "https://example.com/one/tao/%2fB/\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "https://example.com/one/t%61o/%2F%42/"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "https://example.com/one/tao/%2FB/\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -2825,12 +2892,28 @@
-                 "path=%61"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "https://example.com/one/tao/%2fB/%2561\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "https://example.com/one/t%61o/%2F%42/",
-+                "--append",
-+                "path=%61"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "https://example.com/one/tao/%2FB/%2561\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -2991,36 +3074,78 @@
-                 "http://example.com/?a=%5D"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "http://example.com/?a=%5d\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "http://example.com/?a=%5D"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "http://example.com/?a=%5D\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-                 "http://example.com/?a=%5D&b=%5D"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "http://example.com/?a=%5d&b=%5d\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "http://example.com/?a=%5D&b=%5D"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "http://example.com/?a=%5D&b=%5D\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-                 "sftp://us%65r:pwd;giraffe@odd"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "sftp://user:pwd%3bgiraffe@odd/\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "sftp://us%65r:pwd;giraffe@odd"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "sftp://user:pwd%3Bgiraffe@odd/\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
-@@ -3055,12 +3180,28 @@
-                 "[:password]"
-             ]
-         },
-+        "excludes": ["uppercase-hex"],
-         "expected": {
-             "stdout": "pwd%3bgiraffe\n",
-             "stderr": "",
-             "returncode": 0
-         }
-     },
-+    {
-+        "input": {
-+            "arguments": [
-+                "sftp://us%65r:pwd;giraffe@odd",
-+                "--get",
-+                "[:password]"
-+            ]
-+        },
-+        "required": ["uppercase-hex"],
-+        "expected": {
-+            "stdout": "pwd%3Bgiraffe\n",
-+            "stderr": "",
-+            "returncode": 0
-+        }
-+    },
-     {
-         "input": {
-             "arguments": [
