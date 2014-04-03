From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] Make glib compile on SmartOS
Date: Thu, 03 Apr 2014 17:17:07 +0000
Message-ID: <2117.patch.1f093aea0a54@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/1f093aea0a542f928a29c9dce655133b68c1ffd2
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix   |  4 +++-
 .../libraries/glib/patch-gio_glocalfile.c     | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/glib/patch-gio_glocalfile.c

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 6fa77b233c67..ab7df9d49ed8 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -57,11 +57,13 @@ stdenv.mkDerivation rec {
 
   configureFlags =
     optional stdenv.isDarwin "--disable-compile-warnings"
-    ++ optional stdenv.isSunOS "--disable-modular-tests";
+    ++ optional stdenv.isSunOS ["--disable-modular-tests" "--with-libiconv"];
 
   NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin " -lintl"
     + optionalString stdenv.isSunOS " -DBSD_COMP";
 
+  patches = stdenv.lib.optional stdenv.isSunOS [./patch-gio_glocalfile.c];
+
   enableParallelBuilding = true;
 
   inherit doCheck;
diff --git a/pkgs/development/libraries/glib/patch-gio_glocalfile.c b/pkgs/development/libraries/glib/patch-gio_glocalfile.c
new file mode 100644
index 000000000000..3dc04e2bce35
--- /dev/null
+++ b/pkgs/development/libraries/glib/patch-gio_glocalfile.c
@@ -0,0 +1,21 @@
+$NetBSD: patch-gio_glocalfile.c,v 1.1 2013/04/19 22:21:41 prlw1 Exp $
+
+In is_remote_fs(), statfs_result is also used in the USE_STATVFS
+case.
+    
+https://bugzilla.gnome.org/show_bug.cgi?id=698348
+
+--- glib-2.36.4/gio/glocalfile.c.orig	2013-03-25 17:02:43.000000000 +0000
++++ glib-2.36.4/gio/glocalfile.c
+@@ -2422,10 +2422,10 @@ static gboolean
+ is_remote_fs (const gchar *filename)
+ {
+   const char *fsname = NULL;
++  int statfs_result = 0;
+ 
+ #ifdef USE_STATFS
+   struct statfs statfs_buffer;
+-  int statfs_result = 0;
+ 
+ #if STATFS_ARGS == 2
+   statfs_result = statfs (filename, &statfs_buffer);
