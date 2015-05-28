From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cygwin: for 2.7.10 export-PyNode_SizeOf patch not needed anymore
Date: Thu, 28 May 2015 10:11:35 +0000
Message-ID: <8035.patch.93d507cac874@nixpkgs.nixlore.dev>
In-Reply-To: <8035@nixpkgs.nixlore.dev>
References: <8035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8035/commits/93d507cac874df274992c6038a07ca91994fc6d9
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/2.7/2.7.5-export-PyNode_SizeOf.patch     | 13 -------------
 .../development/interpreters/python/2.7/default.nix |  1 -
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch

diff --git a/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch b/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch
deleted file mode 100644
index e5efd6266902..000000000000
--- a/pkgs/development/interpreters/python/2.7/2.7.5-export-PyNode_SizeOf.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-For the parser extension
-
---- origsrc/Include/node.h	2013-05-11 22:32:41.000000000 -0500
-+++ src/Include/node.h	2013-06-04 02:55:03.949347500 -0500
-@@ -21,7 +21,7 @@ PyAPI_FUNC(int) PyNode_AddChild(node *n,
-                                       char *str, int lineno, int col_offset);
- PyAPI_FUNC(void) PyNode_Free(node *n);
- #ifndef Py_LIMITED_API
--Py_ssize_t _PyNode_SizeOf(node *n);
-+PyAPI_FUNC(Py_ssize_t) _PyNode_SizeOf(node *n);
- #endif
- 
- /* Node access functions */
diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index eebd4514571e..e67c26829984 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -51,7 +51,6 @@ let
       ./2.7.3-dylib.patch
       ./2.7.3-getpath-exe-extension.patch
       ./2.7.3-no-libm.patch
-      ./2.7.5-export-PyNode_SizeOf.patch
     ];
 
   preConfigure = ''
