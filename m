From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] Update glib to 2.40
Date: Thu, 03 Apr 2014 17:17:20 +0000
Message-ID: <2117.patch.e6dd5f57a3c0@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/e6dd5f57a3c0d0a0d798dfb74c02de39f17ac3d2
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is no longer required for Illumos!
---
 pkgs/development/libraries/glib/default.nix   |  7 +++----
 .../libraries/glib/patch-gio_glocalfile.c     | 21 -------------------
 2 files changed, 3 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/development/libraries/glib/patch-gio_glocalfile.c

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index ab7df9d49ed8..37530b0b5adf 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -35,8 +35,8 @@ let
     ln -sr -t "$out/include/" "$out"/lib/*/include/* 2>/dev/null || true
   '';
 
-  ver_maj = "2.38";
-  ver_min = "2";
+  ver_maj = "2.40";
+  ver_min = "0";
 in
 with { inherit (stdenv.lib) optional optionals optionalString; };
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glib/${ver_maj}/${name}.tar.xz";
-    sha256 = "0d2px8m77603s5pm3md4bcm5d0ksbcsb6ik1w52hjslnq1a9hsh5";
+    sha256 = "1d98mbqjmc34s8095lkw1j1bwvnnkw9581yfvjaikjvfjsaz29qd";
   };
 
   buildInputs = [ libelf ]
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = optionalString stdenv.isDarwin " -lintl"
     + optionalString stdenv.isSunOS " -DBSD_COMP";
 
-  patches = stdenv.lib.optional stdenv.isSunOS [./patch-gio_glocalfile.c];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/libraries/glib/patch-gio_glocalfile.c b/pkgs/development/libraries/glib/patch-gio_glocalfile.c
deleted file mode 100644
index 3dc04e2bce35..000000000000
--- a/pkgs/development/libraries/glib/patch-gio_glocalfile.c
+++ /dev/null
@@ -1,21 +0,0 @@
-$NetBSD: patch-gio_glocalfile.c,v 1.1 2013/04/19 22:21:41 prlw1 Exp $
-
-In is_remote_fs(), statfs_result is also used in the USE_STATVFS
-case.
-    
-https://bugzilla.gnome.org/show_bug.cgi?id=698348
-
---- glib-2.36.4/gio/glocalfile.c.orig	2013-03-25 17:02:43.000000000 +0000
-+++ glib-2.36.4/gio/glocalfile.c
-@@ -2422,10 +2422,10 @@ static gboolean
- is_remote_fs (const gchar *filename)
- {
-   const char *fsname = NULL;
-+  int statfs_result = 0;
- 
- #ifdef USE_STATFS
-   struct statfs statfs_buffer;
--  int statfs_result = 0;
- 
- #if STATFS_ARGS == 2
-   statfs_result = statfs (filename, &statfs_buffer);
