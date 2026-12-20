From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python316: 3.16.0a1 -> 3.16.0a3
Date: Sun, 20 Dec 2026 20:46:25 +0000
Message-ID: <605201.patch.2eb4bed921f2@nixpkgs.nixlore.dev>
In-Reply-To: <605201@nixpkgs.nixlore.dev>
References: <605201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605201/commits/2eb4bed921f25cc60018a5136dcb89cc880380b6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/3.16/whatsnew/changelog.html#python-3-16-0-alpha-3

Fixes:
CVE 2026-147483, CVE 2026-124851, CVE 2026-124317, CVE 2026-128241,
CVE 2026-134703, CVE 2026-16052, CVE 2026-115791, CVE 2026-124249,
CVE 2026-19552, CVE 2026-113351, CVE 2026-115506, CVE 2026-117610,
CVE 2026-118370, CVE 2026-116566, CVE 2026-115559, CVE 2026-107784,
CVE 2026-114583, CVE 2026-115557,
---
 .../python/cpython/3.14/mimetypes.patch       | 21 ----------
 .../interpreters/python/cpython/default.nix   |  7 +---
 .../python/cpython/mimetypes.patch            | 40 +++++++++----------
 .../interpreters/python/default.nix           |  4 +-
 4 files changed, 23 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch

diff --git a/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch b/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch
deleted file mode 100644
index f7531a9883cb..000000000000
--- a/pkgs/development/interpreters/python/cpython/3.14/mimetypes.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/Lib/mimetypes.py b/Lib/mimetypes.py
-index ba942c6..ec82ef0 100644
---- a/Lib/mimetypes.py
-+++ b/Lib/mimetypes.py
-@@ -49,15 +49,7 @@ if sys.platform == "win32":
-     knownfiles = []
- else:
-     knownfiles = [
--        "/etc/mime.types",
--        "/etc/httpd/mime.types",                    # Mac OS X
--        "/etc/httpd/conf/mime.types",               # Apache
--        "/etc/apache/mime.types",                   # Apache 1
--        "/etc/apache2/mime.types",                  # Apache 2
--        "/usr/local/etc/httpd/conf/mime.types",
--        "/usr/local/lib/netscape/mime.types",
--        "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
--        "/usr/local/etc/mime.types",                # Apache 1.3
-+        "@mime-types@/etc/mime.types"
-         ]
- 
- inited = False
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 80a24733a7c4..3ddd9f6c484c 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -397,16 +397,13 @@ stdenv.mkDerivation (finalAttrs: {
     # errors.
     ./virtualenv-permissions.patch
   ]
-  ++ optionals (pythonAtLeast "3.13" && pythonOlder "3.14") [
+  ++ optionals isPy313 [
     ./3.13/virtualenv-permissions.patch
   ]
-  ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
+  ++ optionals mimetypesSupport [
     # Make the mimetypes module refer to the right file
     ./mimetypes.patch
   ]
-  ++ optionals (mimetypesSupport && pythonOlder "3.16") [
-    ./3.14/mimetypes.patch
-  ]
   ++ optionals (hasDistutilsCxxPatch && pythonOlder "3.12") [
     # Fix for http://bugs.python.org/issue1222585
     # Upstream distutils is calling C compiler to compile C++ code, which
diff --git a/pkgs/development/interpreters/python/cpython/mimetypes.patch b/pkgs/development/interpreters/python/cpython/mimetypes.patch
index 4ea700a1f2a7..f7531a9883cb 100644
--- a/pkgs/development/interpreters/python/cpython/mimetypes.patch
+++ b/pkgs/development/interpreters/python/cpython/mimetypes.patch
@@ -1,23 +1,21 @@
-diff --git i/Lib/mimetypes.py w/Lib/mimetypes.py
-index f3343c8..ab5b886 100644
---- i/Lib/mimetypes.py
-+++ w/Lib/mimetypes.py
-@@ -40,16 +40,8 @@
- ]
- 
- knownfiles = [
--    "/etc/mime.types",
--    "/etc/httpd/mime.types",                    # Mac OS X
--    "/etc/httpd/conf/mime.types",               # Apache
--    "/etc/apache/mime.types",                   # Apache 1
--    "/etc/apache2/mime.types",                  # Apache 2
--    "/usr/local/etc/httpd/conf/mime.types",
--    "/usr/local/lib/netscape/mime.types",
--    "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
--    "/usr/local/etc/mime.types",                # Apache 1.3
--    ]
-+    "@mime-types@/etc/mime.types",
-+]
+diff --git a/Lib/mimetypes.py b/Lib/mimetypes.py
+index ba942c6..ec82ef0 100644
+--- a/Lib/mimetypes.py
++++ b/Lib/mimetypes.py
+@@ -49,15 +49,7 @@ if sys.platform == "win32":
+     knownfiles = []
+ else:
+     knownfiles = [
+-        "/etc/mime.types",
+-        "/etc/httpd/mime.types",                    # Mac OS X
+-        "/etc/httpd/conf/mime.types",               # Apache
+-        "/etc/apache/mime.types",                   # Apache 1
+-        "/etc/apache2/mime.types",                  # Apache 2
+-        "/usr/local/etc/httpd/conf/mime.types",
+-        "/usr/local/lib/netscape/mime.types",
+-        "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
+-        "/usr/local/etc/mime.types",                # Apache 1.3
++        "@mime-types@/etc/mime.types"
+         ]
  
  inited = False
- _db = None
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 6653938d2bee..4ed8eb282887 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -92,9 +92,9 @@
         major = "3";
         minor = "16";
         patch = "0";
-        suffix = "a1";
+        suffix = "a3";
       };
-      hash = "sha256-3KqQKUNrcj4zQSxoyhfwEwvnMFjkejp8BJy4zfYDTuk=";
+      hash = "sha256-ME+E+Y76227ldmuuZI1k3/F3nlNY3okti4cgFVBmqME=";
       inherit passthruFun;
     };
 
