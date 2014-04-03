From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] GlusterFS (server only) compiles on SmartOS
Date: Thu, 03 Apr 2014 17:17:08 +0000
Message-ID: <2117.patch.e1b0d0d8edc3@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/e1b0d0d8edc3e5ed0b558be9f8ad82d9654b8c2f
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/glusterfs/default.nix  | 25 +++++++++++++++++--
 .../disable-non-std-dir-testing.diff          | 22 ++++++++++++++++
 2 files changed, 45 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/tools/filesystems/glusterfs/disable-non-std-dir-testing.diff

diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
index 2cb599f6a64a..496a00928510 100644
--- a/pkgs/tools/filesystems/glusterfs/default.nix
+++ b/pkgs/tools/filesystems/glusterfs/default.nix
@@ -9,8 +9,8 @@ let
     url="http://download.gluster.org/pub/gluster/glusterfs/3.4/3.4.2/glusterfs-3.4.2.tar.gz";
     sha256="1vzdihsy4da11jsa46n1n2xk6d40g7v0zrlqvs3pb9k07fql5kag";
   };
-  buildInputs = [
-    fuse bison flex openssl python ncurses readline
+  buildInputs = (stdenv.lib.optional (!stdenv.isSunOS) [fuse]) ++ [
+    bison flex openssl python ncurses readline
   ];
 in
 stdenv.mkDerivation
@@ -19,11 +19,32 @@ rec {
   inherit buildInputs;
   configureFlags = [
     ''--with-mountutildir="$out/sbin"''
+    (stdenv.lib.optionalString stdenv.isSunOS "--disable-fusermount")
     ];
   src = fetchurl {
     inherit (s) url sha256;
   };
 
+  patches = stdenv.lib.optional stdenv.isSunOS [./disable-non-std-dir-testing.diff];
+
+  preConfigure = stdenv.lib.optionalString stdenv.isSunOS ''
+    find . -name \*.c -or -name \*.h -exec sed -i \
+      -e 's|\su_int| uint|g'\
+      -e 's|<sys/cdefs.h>|<sys/types.h>|g' {} \;
+
+    mv ./api/src/glfs.h ./api/src/glfs.h.orig
+    cat > ./api/src/glfs.h <<-EOF
+      #ifdef        __cplusplus
+      # define __BEGIN_DECLS  extern "C" {
+      # define __END_DECLS    }
+      #else
+      # define __BEGIN_DECLS
+      # define __END_DECLS
+      #endif
+    EOF
+    cat ./api/src/glfs.h.orig >> ./api/src/glfs.h
+  '';
+
   meta = {
     inherit (s) version;
     description = "Distributed storage system";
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
