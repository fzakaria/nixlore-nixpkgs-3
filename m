From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/92] sofia_sip: 1.13.17 -> 1.13.20
Date: Fri, 18 Dec 2026 20:43:14 +0000
Message-ID: <604396.patch.28d3b073d25d@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/28d3b073d25d79ac44353c3d54c05d4807b24441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/freeswitch/sofia-sip/compare/v1.13.17...v1.13.20
Assisted-by: Claude (Claude Opus 5.5)
(cherry picked from commit d3635384e325d529d59dcfc64df03d253c2defc4)
---
 ...x-incompatible-pointer-type-in-tests.patch | 25 +++++++++++++++++++
 pkgs/by-name/so/sofia_sip/package.nix         | 21 ++++++++--------
 2 files changed, 36 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/so/sofia_sip/fix-incompatible-pointer-type-in-tests.patch

diff --git a/pkgs/by-name/so/sofia_sip/fix-incompatible-pointer-type-in-tests.patch b/pkgs/by-name/so/sofia_sip/fix-incompatible-pointer-type-in-tests.patch
new file mode 100644
index 000000000000..61087412c9c0
--- /dev/null
+++ b/pkgs/by-name/so/sofia_sip/fix-incompatible-pointer-type-in-tests.patch
@@ -0,0 +1,25 @@
+From 5bb3ea981d037cf709c28ec5f8b1553debc8f3c4 Mon Sep 17 00:00:00 2001
+From: Elliott Sales de Andrade <quantum.analyst@gmail.com>
+Date: Fri, 2 May 2025 01:48:58 -0400
+Subject: [PATCH] Fix incompatible pointer type when building tests
+
+---
+ libsofia-sip-ua/msg/test_msg.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libsofia-sip-ua/msg/test_msg.c b/libsofia-sip-ua/msg/test_msg.c
+index cb45937a083cd6342d4c8505f54f8abebf5d6301..4be814a662b818e7f156cd6bf9e84a65175867c2 100644
+--- a/libsofia-sip-ua/msg/test_msg.c
++++ b/libsofia-sip-ua/msg/test_msg.c
+@@ -1178,7 +1178,7 @@ int test_copy(void)
+     char dst[8];
+     const char *src = "1234567";
+ 
+-    char *start = &dst;
++    char *start = &dst[0];
+     char *end = start+sizeof(dst);
+     MSG_STRING_E(start, end, src);
+     TEST_S(dst, src);
+-- 
+2.43.0
+
diff --git a/pkgs/by-name/so/sofia_sip/package.nix b/pkgs/by-name/so/sofia_sip/package.nix
index 98b4dc63220a..76f3e77de113 100644
--- a/pkgs/by-name/so/sofia_sip/package.nix
+++ b/pkgs/by-name/so/sofia_sip/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   gitUpdater,
   testers,
   autoconf,
@@ -18,22 +17,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sofia-sip";
-  version = "1.13.17";
+  version = "1.13.20";
 
   src = fetchFromGitHub {
     owner = "freeswitch";
     repo = "sofia-sip";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7QmK2UxEO5lC0KBDWB3bwKTy0Nc7WrdTLjoQYzezoaY=";
+    hash = "sha256-xZAj8TAb/klTSVYlJnqOGzpIgsZa+MBQ/MjkyEUUryk=";
   };
 
   patches = [
-    # Fix build with gcc 14 from https://github.com/freeswitch/sofia-sip/pull/249
-    (fetchpatch2 {
-      name = "sofia-sip-fix-incompatible-pointer-type.patch";
-      url = "https://github.com/freeswitch/sofia-sip/commit/46b02f0655af0a9594e805f09a8ee99278f84777.patch?full_index=1";
-      hash = "sha256-bZzjg7GBxR2wSlPH81krZRCK43OirGLWH/lrLRZ0L0k=";
-    })
+    # Fix build of the tests with gcc 14 and later
+    # https://github.com/freeswitch/sofia-sip/pull/295
+    ./fix-incompatible-pointer-type-in-tests.patch
 
     # Disable some failing tests
     # https://github.com/freeswitch/sofia-sip/issues/234
@@ -47,9 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   # This actually breaks these tests, leading to bash trying to execute itself
   # https://github.com/freeswitch/sofia-sip/issues/234
+  #
+  # check_nta, test_nta_api and test_nta fail to link, because nta.c calls
+  # nua_client_intercept_query_results since https://github.com/freeswitch/sofia-sip/pull/290
   postPatch = ''
     substituteInPlace libsofia-sip-ua/nta/Makefile.am \
-      --replace-fail 'TESTS_ENVIRONMENT =' '#TESTS_ENVIRONMENT ='
+      --replace-fail 'TESTS_ENVIRONMENT =' '#TESTS_ENVIRONMENT =' \
+      --replace-fail 'check_nta test_nta_api test_nta portbind' 'portbind' \
+      --replace-fail 'run_test_nta_api' ""
   '';
 
   strictDeps = true;
