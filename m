From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-wrapper: dont inconditionnally include glibc
Date: Mon, 06 Aug 2018 07:08:05 +0000
Message-ID: <44538.patch.da6e08b41b12@nixpkgs.nixlore.dev>
In-Reply-To: <44538@nixpkgs.nixlore.dev>
References: <44538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44538/commits/da6e08b41b126fcb0242bfa5d6f4c47bf28f8f0e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... headers even when using -nostdinc or -nolibc (clang attribute)
---
 pkgs/build-support/cc-wrapper/add-flags.sh  |  5 ++++-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 24 ++++++++++++---------
 2 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-flags.sh b/pkgs/build-support/cc-wrapper/add-flags.sh
index 9762894607ac..3554ecc84e93 100644
--- a/pkgs/build-support/cc-wrapper/add-flags.sh
+++ b/pkgs/build-support/cc-wrapper/add-flags.sh
@@ -16,6 +16,9 @@ var_templates_bool=(
 
 accumulateRoles
 
+cppInclude="$1"
+noLibc="$2"
+
 # We need to mangle names for hygiene, but also take parameters/overrides
 # from the environment.
 for var in "${var_templates_list[@]}"; do
@@ -31,7 +34,7 @@ NIX_@infixSalt@_CFLAGS_COMPILE="-B@out@/bin/ $NIX_@infixSalt@_CFLAGS_COMPILE"
 # Export and assign separately in order that a failing $(..) will fail
 # the script.
 
-if [ -e @out@/nix-support/libc-cflags ]; then
+if [ -e @out@/nix-support/libc-cflags ] && ([ $cppInclude -ne 0 ]); then
     NIX_@infixSalt@_CFLAGS_COMPILE="$(< @out@/nix-support/libc-cflags) $NIX_@infixSalt@_CFLAGS_COMPILE"
 fi
 
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 1b43d7cc211a..5e6a0e92db77 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -17,21 +17,12 @@ fi
 
 source @out@/nix-support/utils.bash
 
-# Flirting with a layer violation here.
-if [ -z "${NIX_BINTOOLS_WRAPPER_@infixSalt@_FLAGS_SET:-}" ]; then
-    source @bintools@/nix-support/add-flags.sh
-fi
-
-# Put this one second so libc ldflags take priority.
-if [ -z "${NIX_CC_WRAPPER_@infixSalt@_FLAGS_SET:-}" ]; then
-    source @out@/nix-support/add-flags.sh
-fi
-
 
 # Parse command line options and set several variables.
 # For instance, figure out if linker flags should be passed.
 # GCC prints annoying warnings when they are not needed.
 dontLink=0
+noLibc=0
 nonFlagArgs=0
 # shellcheck disable=SC2193
 [[ "@prog@" = *++ ]] && isCpp=1 || isCpp=0
@@ -61,6 +52,8 @@ while (( "$n" < "$nParams" )); do
         isCpp=1
     elif [ "$p" = -nostdlib ]; then
         isCpp=-1
+    elif [ "$p" = -nolibc ]; then
+        noLibc=1
     elif [ "$p" = -nostdinc ]; then
         cppInclude=0
     elif [ "$p" = -nostdinc++ ]; then
@@ -72,6 +65,17 @@ while (( "$n" < "$nParams" )); do
     n+=1
 done
 
+# Flirting with a layer violation here.
+if [ -z "${NIX_BINTOOLS_WRAPPER_@infixSalt@_FLAGS_SET:-}" ]; then
+    source @bintools@/nix-support/add-flags.sh
+fi
+
+# Put this one second so libc ldflags take priority.
+if [ -z "${NIX_CC_WRAPPER_@infixSalt@_FLAGS_SET:-}" ]; then
+    source @out@/nix-support/add-flags.sh $cppInclude $noLibc
+fi
+
+
 # If we pass a flag like -Wl, then gcc will call the linker unless it
 # can figure out that it has to do something else (e.g., because of a
 # "-c" flag).  So if no non-flag arguments are given, don't pass any
