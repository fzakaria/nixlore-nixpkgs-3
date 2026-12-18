From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/92] spandsp3: 3.0.0 -> 3.1.1
Date: Fri, 18 Dec 2026 20:43:15 +0000
Message-ID: <604396.patch.c0961b43a45d@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/c0961b43a45db46c6a2ef17df94d551021514602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/freeswitch/spandsp/releases/tag/v3.1.1
Assisted-by: Claude (Claude Opus 5.5)
(cherry picked from commit 8b5732aaccfe163d7ad1e733ee683b2640099dcf)
---
 pkgs/development/libraries/spandsp/3.nix      | 15 ++++--
 pkgs/development/libraries/spandsp/common.nix |  3 --
 .../development/libraries/spandsp/default.nix |  3 ++
 .../spandsp/fix-bit-operations-ub-3.1.patch   | 51 +++++++++++++++++++
 4 files changed, 66 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/spandsp/fix-bit-operations-ub-3.1.patch

diff --git a/pkgs/development/libraries/spandsp/3.nix b/pkgs/development/libraries/spandsp/3.nix
index 710955d0311b..f67372876257 100644
--- a/pkgs/development/libraries/spandsp/3.nix
+++ b/pkgs/development/libraries/spandsp/3.nix
@@ -5,17 +5,20 @@
 }:
 
 ((callPackage ./common.nix { }) {
-  version = "3.0.0";
+  version = "3.1.1";
   src = fetchFromGitHub {
     owner = "freeswitch";
     repo = "spandsp";
-    rev = "6ec23e5a7e411a22d59e5678d12c4d2942c4a4b6"; # upstream does not seem to believe in tags
-    hash = "sha256-x5cmFhJ/OVnIKUWUX0HOz73XRJoU2W1diSv+4VPSgA8=";
+    tag = "v3.1.1";
+    hash = "sha256-RTJNWuKAXAxRnMp14t9TXQombXqwvSplstBJ+OlzA9w=";
   };
 
   patches = [
     # https://github.com/freeswitch/spandsp/pull/120
     ./Fix-buffer-overrun-in-t85-tests.patch
+
+    # https://github.com/freeswitch/spandsp/pull/116
+    ./fix-bit-operations-ub-3.1.patch
   ];
 }).overrideAttrs
   (
@@ -23,5 +26,11 @@
       propagatedBuildInputs = previousAttrs.propagatedBuildInputs or [ ] ++ [
         libjpeg
       ];
+
+      disabledTests = previousAttrs.disabledTests ++ [
+        # Need /dev/spandsp, like pseudo_terminal_tests
+        "sprt_tests"
+        "v150_1_tests"
+      ];
     }
   )
diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index 8ceab5257191..c103acb4ddbf 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -40,9 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/freeswitch/spandsp/pull/111
     ./Fix-tests-pcap_parse-build-on-musl.patch
-
-    # https://github.com/freeswitch/spandsp/pull/116
-    ./fix-bit-operations-ub.patch
   ]
   ++ patches;
 
diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
index 0cef9217c6c9..48f38c0f3f6e 100644
--- a/pkgs/development/libraries/spandsp/default.nix
+++ b/pkgs/development/libraries/spandsp/default.nix
@@ -11,6 +11,9 @@
     hash = "sha256-zAU6xn6KxLuZLyWP2U8nWnhy35Wfaod2OWX+q/3MlGU=";
   };
   patches = [
+    # https://github.com/freeswitch/spandsp/pull/116
+    ./fix-bit-operations-ub.patch
+
     (fetchpatch {
       url = "https://github.com/freeswitch/spandsp/commit/f7b96b08db148763039cf3459d0e00da9636eb92.patch";
       includes = [
diff --git a/pkgs/development/libraries/spandsp/fix-bit-operations-ub-3.1.patch b/pkgs/development/libraries/spandsp/fix-bit-operations-ub-3.1.patch
new file mode 100644
index 000000000000..7b3922a4a5da
--- /dev/null
+++ b/pkgs/development/libraries/spandsp/fix-bit-operations-ub-3.1.patch
@@ -0,0 +1,51 @@
+From 6366823f4c6a1641543a0f3859afcafccf2e47af Mon Sep 17 00:00:00 2001
+From: Amaan Qureshi <git@amaanq.com>
+Date: Wed, 11 Mar 2026 23:34:26 -0400
+Subject: [PATCH] tests: fix undefined behavior in `bit_operations_tests`
+
+The `most_significant_one32`/`least_significant_one32` test loop
+started at `i = -1`, which produces a shift of `1U << -1`. This is
+undefined behavior per the C standard, as the shift count must be in
+`[0, bit_width)`. On x86 this happened to produce `0x80000000` due to
+masking the shift count to 5 bits, but on ppc64be it produces `0`,
+causing a spurious test failure.
+
+This commit starts the loop at `i = 0` instead. Testing the zero-input
+case is not meaningful here since `most_significant_one32(0)` itself
+invokes UB internally (`1 << top_bit(0)` where `top_bit` returns `-1`).
+I've also fixed the printf format strings to use `1U` instead of `1` to
+avoid signed overflow when `i = 31`.
+---
+ tests/bit_operations_tests.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/tests/bit_operations_tests.c b/tests/bit_operations_tests.c
+index f28addc..fa7c0a2 100644
+--- a/tests/bit_operations_tests.c
++++ b/tests/bit_operations_tests.c
+@@ -288,19 +288,19 @@ int main(int argc, char *argv[])
+     }
+     /*endfor*/
+ 
+-    for (i = -1;  i < 32;  i++)
++    for (i = 0;  i < 32;  i++)
+     {
+         ax32 = most_significant_one32(1U << i);
+         if (ax32 != (1U << i))
+         {
+-            printf("Test failed: most significant one 32 - %x %" PRIx32 " %x\n", i, ax32, (1 << i));
++            printf("Test failed: most significant one 32 - %x %" PRIx32 " %x\n", i, ax32, (1U << i));
+             exit(2);
+         }
+         /*endif*/
+         ax32 = least_significant_one32(1U << i);
+         if (ax32 != (1U << i))
+         {
+-            printf("Test failed: least significant one 32 - %x %" PRIx32 " %x\n", i, ax32, (1 << i));
++            printf("Test failed: least significant one 32 - %x %" PRIx32 " %x\n", i, ax32, (1U << i));
+             exit(2);
+         }
+         /*endif*/
+-- 
+2.43.0
+
