From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mailutils: use fetchpatch instead of patch
Date: Sun, 23 Jul 2017 10:49:39 +0000
Message-ID: <27580.patch.20f6e38ed980@nixpkgs.nixlore.dev>
In-Reply-To: <27580@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580/commits/20f6e38ed980de93ab2fbae80e70b9dc54ae0104
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mailutils/default.nix   |  7 +-
 .../fix-build-gentoo-bug-612712.patch         | 70 -------------------
 2 files changed, 5 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/tools/networking/mailutils/fix-build-gentoo-bug-612712.patch

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index 026dbb7a4cfa..9a8937f1d066 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit
+{ stdenv, fetchgit, fetchpatch
 , autoconf, automake, bison, dejagnu, flex, gettext, git, libtool, pkgconfig, rsync, wget
 , gdbm, pam, readline, ncurses, gnutls, guile, texinfo, gnum4, sasl, fribidi, nettools
 , gss, mysql }:
@@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
-    ./fix-build-gentoo-bug-612712.patch
+    (fetchpatch {
+      url = "http://git.gnu.org.ua/cgit/mailutils.git/patch/?id=afbb33cf9ff750e93a9a4c1f51a3b62d584f056e";
+      sha256 = "1w72ymxlkqj2y3gqd2r27g79hxw7xa6j790shsg9i5jhhz3vknjx";
+    })
     ./fix-build-mb-len-max.patch
     ./fix-test-ali-awk.patch
     ./path-to-cat.patch
diff --git a/pkgs/tools/networking/mailutils/fix-build-gentoo-bug-612712.patch b/pkgs/tools/networking/mailutils/fix-build-gentoo-bug-612712.patch
deleted file mode 100644
index 7036cd68ca34..000000000000
--- a/pkgs/tools/networking/mailutils/fix-build-gentoo-bug-612712.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From afbb33cf9ff750e93a9a4c1f51a3b62d584f056e Mon Sep 17 00:00:00 2001
-From: Sergey Poznyakoff <gray@gnu.org>
-Date: Sun, 19 Mar 2017 17:31:08 +0200
-Subject: Fix a bug in field-map handling.
-
-* libmailutils/cfg/driver.c (parse_mapping): Fix expected value type.
-* libmu_auth/sql.c (get_field): Remove left-over mu_assoc_ref call
-(see 622bc770).
----
- NEWS                      |  2 +-
- libmailutils/cfg/driver.c |  7 ++++++-
- libmu_auth/sql.c          | 11 +++++++----
- 3 files changed, 14 insertions(+), 6 deletions(-)
-
-diff --git a/libmailutils/cfg/driver.c b/libmailutils/cfg/driver.c
-index 7da75a8..8af543d 100644
---- a/libmailutils/cfg/driver.c
-+++ b/libmailutils/cfg/driver.c
-@@ -617,10 +617,15 @@ static int
- parse_mapping (void *item, void *data)
- {
-   struct mapping_closure *clos = data;
--  char *str = item;
-+  struct mu_config_value *cval = item;
-+  char const *str;
-   size_t len;
-   char *key, *val;
-   int rc;
-+
-+  if (mu_cfg_assert_value_type (cval, MU_CFG_STRING))
-+    return 1;
-+  str = cval->v.string;
-   
-   len = strcspn (str, "=");
-   if (str[len] == 0)
-diff --git a/libmu_auth/sql.c b/libmu_auth/sql.c
-index d69c36c..c50598d 100644
---- a/libmu_auth/sql.c
-+++ b/libmu_auth/sql.c
-@@ -214,20 +214,23 @@ mu_sql_expand_query (const char *query, const char *ustr)
- static int
- get_field (mu_sql_connection_t conn, const char *id, char **ret, int mandatory)
- {
--  const char **name = mu_assoc_ref (mu_sql_module_config.field_map, id);
--  int rc = mu_sql_get_field (conn, 0, name ? *name : id, ret);
-+  int rc;
-+  const char *name = mu_assoc_get (mu_sql_module_config.field_map, id);
-+  if (!name)
-+    name = id;
-+  rc = mu_sql_get_field (conn, 0, name, ret);
-   if (rc)
-     {
-       if (mandatory || rc != MU_ERR_NOENT)
- 	mu_error (_("cannot get SQL field `%s' (`%s'): %s"),
--		  id, name ? *name : id, mu_strerror (rc));
-+		  id, name, mu_strerror (rc));
-     }
-   else if (!*ret)
-     {
-       if (mandatory)
- 	{
- 	  mu_error (_("SQL field `%s' (`%s') has NULL value"),
--		    id, name ? *name : id);
-+		    id, name);
- 	  rc = MU_ERR_READ;
- 	}
-       else
--- 
-cgit v1.0-41-gc330
-
