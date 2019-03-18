From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hy: remove in-tree patch
Date: Mon, 18 Mar 2019 22:26:01 +0000
Message-ID: <57882.patch.edf16e2c8f38@nixpkgs.nixlore.dev>
In-Reply-To: <57882@nixpkgs.nixlore.dev>
References: <57882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57882/commits/edf16e2c8f3802a77af7fea564119cdcde4b9654
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hy/bytecode-error-handling.patch          | 27 -------------------
 1 file changed, 27 deletions(-)
 delete mode 100644 pkgs/development/interpreters/hy/bytecode-error-handling.patch

diff --git a/pkgs/development/interpreters/hy/bytecode-error-handling.patch b/pkgs/development/interpreters/hy/bytecode-error-handling.patch
deleted file mode 100644
index 85acd1b0056c..000000000000
--- a/pkgs/development/interpreters/hy/bytecode-error-handling.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/hy/importer.py b/hy/importer.py
-index 0e59498..6d31004 100644
---- a/hy/importer.py
-+++ b/hy/importer.py
-@@ -467,9 +467,10 @@ else:
-         if cfile is None:
-             cfile = cache_from_source(filename)
- 
--        f = tempfile.NamedTemporaryFile('wb', dir=os.path.split(cfile)[0],
--                                        delete=False)
-+        f = None
-         try:
-+            f = tempfile.NamedTemporaryFile('wb', dir=os.path.split(cfile)[0],
-+                                            delete=False)
-             f.write('\0\0\0\0')
-             f.write(struct.pack('<I', timestamp))
-             f.write(marshal.dumps(codeobject))
-@@ -489,7 +490,8 @@ else:
-             os.rename(f.name, cfile)
-         except OSError:
-             try:
--                os.unlink(f.name)
-+                if f is not None:
-+                    os.unlink(f.name)
-             except OSError:
-                 pass
- 
