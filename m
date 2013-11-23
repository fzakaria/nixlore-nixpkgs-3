From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] Add missing patch
Date: Sat, 23 Nov 2013 23:30:03 +0000
Message-ID: <1270.patch.464902b0ee0d@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/464902b0ee0df1ce2f4bcf7707dc710d542ea3d6
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to add this in: 422210441ff1728968719fb3c9b311d946fd34a3
---
 .../disable-non-std-dir-testing.diff          | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/tools/filesystems/glusterfs/disable-non-std-dir-testing.diff

diff --git a/pkgs/tools/filesystems/glusterfs/disable-non-std-dir-testing.diff b/pkgs/tools/filesystems/glusterfs/disable-non-std-dir-testing.diff
new file mode 100644
index 000000000000..1dcd2cc85d7e
--- /dev/null
+++ b/pkgs/tools/filesystems/glusterfs/disable-non-std-dir-testing.diff
@@ -0,0 +1,22 @@
+--- glusterfs-3.4.1/xlators/storage/posix/src/posix.c 2013-09-27 12:32:00.000000000 +0000
++++ glusterfs-3.4.1/xlators/storage/posix/src/posix.c 2013-11-19 00:26:18.291432887 +0000
+@@ -3756,9 +3756,9 @@
+                 }
+
+                 if (skip_dirs) {
+-                        if (DT_ISDIR (entry->d_type)) {
++                        /*if (DT_ISDIR (entry->d_type)) {
+                                 continue;
+-                        } else if (hpath) {
++                        } else*/ if (hpath) {
+                                 strcpy (&hpath[len+1],entry->d_name);
+                                 ret = lstat (hpath, &stbuf);
+                                 if (!ret && S_ISDIR (stbuf.st_mode))
+@@ -3785,7 +3785,7 @@
+                 }
+                 this_entry->d_off = telldir (dir);
+                 this_entry->d_ino = entry->d_ino;
+-                this_entry->d_type = entry->d_type;
++                //this_entry->d_type = entry->d_type;
+
+                 list_add_tail (&this_entry->list, &entries->list);
\ No newline at end of file
