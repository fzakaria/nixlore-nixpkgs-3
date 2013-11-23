From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] Add missing patch
Date: Sat, 23 Nov 2013 23:30:02 +0000
Message-ID: <1270.patch.b88f97cf1848@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/b88f97cf1848a29a557f901f073d122b4947756c
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to add this in: 55665448a91b86a77ed0cb6112bf7c342395689e
---
 .../libraries/glib/patch-gio_glocalfile.c     | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/glib/patch-gio_glocalfile.c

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
