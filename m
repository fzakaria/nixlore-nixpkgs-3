From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql_tzinfo_to_sql errors with tzdata 2013f and above
Date: Mon, 26 Jan 2015 08:27:10 +0000
Message-ID: <5981.patch.046f0b488bfc@nixpkgs.nixlore.dev>
In-Reply-To: <5981@nixpkgs.nixlore.dev>
References: <5981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5981/commits/046f0b488bfca06c1ff802bdc11f23dacb533703
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/5.1.x.nix              |   5 +-
 pkgs/servers/sql/mysql/5.5.x.nix              |   4 +
 .../sql/mysql/tztime-symlink-loop-hell.patch  | 103 ++++++++++++++++++
 3 files changed, 111 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/sql/mysql/tztime-symlink-loop-hell.patch

diff --git a/pkgs/servers/sql/mysql/5.1.x.nix b/pkgs/servers/sql/mysql/5.1.x.nix
index 3389f8114896..4844e9ddfd3d 100644
--- a/pkgs/servers/sql/mysql/5.1.x.nix
+++ b/pkgs/servers/sql/mysql/5.1.x.nix
@@ -19,7 +19,10 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_CXXFLAGS = if stdenv.system == "x86_64-linux" then "-fPIC" else "";
   NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isLinux "-lgcc_s";
 
-  patches = [./abi_check.patch];
+  patches = [
+    ./abi_check.patch
+    ./tztime-symlink-loop-hell.patch
+  ];
 
   postInstall =
     ''
diff --git a/pkgs/servers/sql/mysql/5.5.x.nix b/pkgs/servers/sql/mysql/5.5.x.nix
index 64fbabb08001..77445b75f511 100644
--- a/pkgs/servers/sql/mysql/5.5.x.nix
+++ b/pkgs/servers/sql/mysql/5.5.x.nix
@@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "0q29nzmmxm78b89qjfzgm93r0glaam3xw3zfx1k8ihii39v22dsd";
   };
 
+  patches = [
+    ./tztime-symlink-loop-hell.patch
+  ];
+
   preConfigure = stdenv.lib.optional stdenv.isDarwin ''
     ln -s /bin/ps $TMPDIR/ps
     export PATH=$PATH:$TMPDIR
diff --git a/pkgs/servers/sql/mysql/tztime-symlink-loop-hell.patch b/pkgs/servers/sql/mysql/tztime-symlink-loop-hell.patch
new file mode 100644
index 000000000000..14e187b6a4e4
--- /dev/null
+++ b/pkgs/servers/sql/mysql/tztime-symlink-loop-hell.patch
@@ -0,0 +1,103 @@
+Description: mysql_tzinfo_to_sql errors with tzdata 2013f and
+ above Allow only one level of symlink recursion in mysql_tzdata_to_sql, to
+ avoid infinite loops.
+Bug: https://mariadb.atlassian.net/browse/MDEV-5226
+Author: Alexander Barkov <bar@mnogosearch.org>
+Origin: MariaDB,  https://github.com/MariaDB/server/commit/f2cfcd91f56d81d40b1f5e2dbb5b643dc207bf53
+Date: Wed, 13 Nov 2013 18:26:03 +0400
+
+Index: mysql-5.5-5.5.40/sql/tztime.cc
+===================================================================
+--- mysql-5.5-5.5.40.orig/sql/tztime.cc
++++ mysql-5.5-5.5.40/sql/tztime.cc
+@@ -2470,7 +2470,7 @@ char *root_name_end;
+ 
+ */
+ my_bool
+-scan_tz_dir(char * name_end)
++scan_tz_dir(char * name_end, uint symlink_recursion_level)
+ {
+   MY_DIR *cur_dir;
+   char *name_end_tmp;
+@@ -2490,7 +2490,32 @@ scan_tz_dir(char * name_end)
+ 
+       if (MY_S_ISDIR(cur_dir->dir_entry[i].mystat->st_mode))
+       {
+-        if (scan_tz_dir(name_end_tmp))
++        my_bool is_symlink;
++        if ((is_symlink= my_is_symlink(fullname)) &&
++            symlink_recursion_level > 0)
++        {
++          /*
++            The timezone definition data in some Linux distributions
++             (e.g. the "timezone-data-2013f" package in Gentoo)
++            may have synlimks like:
++              /usr/share/zoneinfo/posix/ -> /usr/share/zoneinfo/,
++            so the same timezone files are available under two names
++            (e.g. "CET" and "posix/CET").
++
++            We allow one level of symlink recursion for backward
++            compatibility with earlier timezone data packages that have
++            duplicate copies of the same timezone files inside the root
++            directory and the "posix" subdirectory (instead of symlinking).
++            This makes "posix/CET" still available, but helps to avoid
++            following such symlinks infinitely:
++              /usr/share/zoneinfo/posix/posix/posix/.../posix/
++          */
++          fflush(stdout);
++          fprintf(stderr, "Warning: Skipping directory '%s': "
++                          "to avoid infinite symlink recursion.\n", fullname);
++          continue;
++        }
++        if (scan_tz_dir(name_end_tmp, symlink_recursion_level + is_symlink))
+         {
+           my_dirend(cur_dir);
+           return 1;
+@@ -2502,14 +2527,20 @@ scan_tz_dir(char * name_end)
+         if (!tz_load(fullname, &tz_info, &tz_storage))
+           print_tz_as_sql(root_name_end + 1, &tz_info);
+         else
++        {
++          fflush(stdout);
+           fprintf(stderr,
+                   "Warning: Unable to load '%s' as time zone. Skipping it.\n",
+                   fullname);
++        }
+         free_root(&tz_storage, MYF(0));
+       }
+       else
++      {
++        fflush(stdout);
+         fprintf(stderr, "Warning: '%s' is not regular file or directory\n",
+                 fullname);
++      }
+     }
+   }
+ 
+@@ -2542,8 +2573,9 @@ main(int argc, char **argv)
+     printf("TRUNCATE TABLE time_zone_transition;\n");
+     printf("TRUNCATE TABLE time_zone_transition_type;\n");
+ 
+-    if (scan_tz_dir(root_name_end))
++    if (scan_tz_dir(root_name_end, 0))
+     {
++      fflush(stdout);
+       fprintf(stderr, "There were fatal errors during processing "
+                       "of zoneinfo directory\n");
+       return 1;
+@@ -2562,6 +2594,7 @@ main(int argc, char **argv)
+     {
+       if (tz_load(argv[2], &tz_info, &tz_storage))
+       {
++        fflush(stdout);
+         fprintf(stderr, "Problems with zoneinfo file '%s'\n", argv[2]);
+         return 1;
+       }
+@@ -2571,6 +2604,7 @@ main(int argc, char **argv)
+     {
+       if (tz_load(argv[1], &tz_info, &tz_storage))
+       {
++        fflush(stdout);
+         fprintf(stderr, "Problems with zoneinfo file '%s'\n", argv[2]);
+         return 1;
+       }
