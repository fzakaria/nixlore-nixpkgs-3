From: "R1n4" <r1n4@r1n4.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: 11.1.2 -> 11.2.0
Date: Sat, 02 Jan 2027 05:23:58 +0000
Message-ID: <610441.patch.37c541999510@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/37c541999510e9cd7508703ed88d734af3995449
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qe/qemu/fix-tls-tests-without-tasn1.patch | 31 -------------------
 pkgs/by-name/qe/qemu/package.nix              | 10 ++----
 2 files changed, 2 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/qe/qemu/fix-tls-tests-without-tasn1.patch

diff --git a/pkgs/by-name/qe/qemu/fix-tls-tests-without-tasn1.patch b/pkgs/by-name/qe/qemu/fix-tls-tests-without-tasn1.patch
deleted file mode 100644
index a55e692abff5..000000000000
--- a/pkgs/by-name/qe/qemu/fix-tls-tests-without-tasn1.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/tests/qtest/migration/tls-tests.c b/tests/qtest/migration/tls-tests.c
-index 827cc7bcf8..9bdb1165af 100644
---- a/tests/qtest/migration/tls-tests.c
-+++ b/tests/qtest/migration/tls-tests.c
-@@ -492,6 +492,7 @@ static void test_precopy_tcp_no_tls(char *name, MigrateCommon *args)
-     test_precopy_common(args);
- }
- 
-+#ifdef CONFIG_TASN1
- static void *
- migrate_hook_start_tls_x509_no_host(QTestState *from, QTestState *to)
- {
-@@ -519,7 +520,6 @@ static void test_precopy_tcp_tls_no_hostname(char *name, MigrateCommon *args)
-     test_precopy_common(args);
- }
- 
--#ifdef CONFIG_TASN1
- static void test_precopy_tcp_tls_x509_default_host(char *name,
-                                                    MigrateCommon *args)
- {
-@@ -719,8 +719,10 @@ void migration_test_add_tls(MigrationTestEnv *env)
- 
-     migration_test_add("/migration/precopy/tcp/no-tls",
-                        test_precopy_tcp_no_tls);
-+#ifdef CONFIG_TASN1
-     migration_test_add("/migration/precopy/tcp/tls/no-hostname",
-                        test_precopy_tcp_tls_no_hostname);
-+#endif /* CONFIG_TASN1 */
- 
-     migration_test_add("/migration/precopy/unix/tls/psk",
-                        test_precopy_unix_tls_psk);
diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index e72fbe0f284a..95a426137d96 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -142,11 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString nixosTestRunner "-for-vm-tests"
     + lib.optionalString toolsOnly "-utils"
     + lib.optionalString userOnly "-user";
-  version = "11.1.2";
+  version = "11.2.0";
 
   src = fetchurl {
     url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
-    hash = "sha256-cxtWgeS7GL4xMjFXm479ApbFsBX6NtxTOHS2ObqDgBY=";
+    hash = "sha256-uq5urEptvv+v8ZTiPw/n9yUUSABxuy0PDptww7Sq3tU=";
   };
 
   depsBuildBuild = [
@@ -279,12 +279,6 @@ stdenv.mkDerivation (finalAttrs: {
       sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
       revert = true;
     })
-
-    # Fix compilation of the TLS migration tests when gnutls is available
-    # but libtasn1 is not, as in the minimal build, see #547163.
-    # Submitted upstream, remove when included in a release:
-    # https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg08469.html
-    ./fix-tls-tests-without-tasn1.patch
   ]
   ++ lib.optional nixosTestRunner ./force-uid0-on-9p.patch;
 
