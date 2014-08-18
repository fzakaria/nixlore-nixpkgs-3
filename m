From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gcc-wrapper: Only create response file if needed.
Date: Mon, 18 Aug 2014 09:48:35 +0000
Message-ID: <3654.patch.c7bfaa90bc9f@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/c7bfaa90bc9fdfbda155440e53c4cf254180cc6d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function expandResponseFileArgs() already checks whether expansion
is needed, so let's take that into account in runWithExpandedArgs().

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh |  3 +--
 pkgs/build-support/gcc-wrapper/ld-wrapper.sh  |  3 +--
 pkgs/build-support/gcc-wrapper/utils.sh       | 20 +++++++++++++------
 3 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index f0e4dfa2eaf3..296041f67151 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -17,8 +17,7 @@ dontLink=0
 getVersion=0
 nonFlagArgs=0
 
-argsExpanded=1
-expandResponseFileArgs "$@" || argsExpanded=0
+expandResponseFileArgs "$@"
 
 for i in "${params[@]}"; do
     if test "$i" = "-c"; then
diff --git a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
index b08c7b25f4b7..2ab513baeabf 100644
--- a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
@@ -10,8 +10,7 @@ fi
 
 source @out@/nix-support/utils.sh
 
-argsExpanded=1
-expandResponseFileArgs "$@" || argsExpanded=0
+expandResponseFileArgs "$@"
 
 # Optionally filter out paths not refering to the store.
 if test "$NIX_ENFORCE_PURITY" = "1" -a -n "$NIX_STORE" \
diff --git a/pkgs/build-support/gcc-wrapper/utils.sh b/pkgs/build-support/gcc-wrapper/utils.sh
index a74abb620283..4c90b3dbe114 100644
--- a/pkgs/build-support/gcc-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-wrapper/utils.sh
@@ -24,22 +24,24 @@ badPath() {
 }
 
 
-# Iterates through the passed array, looking for @file arguments and return a
+# Iterates through the passed array, looking for @file arguments and create a
 # new array containing the arguments from @file if the file exists.
 #
-# NOTE: This function has a side-effect of writing to the $params array, and
-# returns 0 if expansion was needed and 1 if it wasn't necessary.
+# NOTE: This function has a side-effect of writing the global variable $params,
+# which holds the newly built array and $responseFileArgsExpanded which is set
+# to 1 if expansion was necessary and 0 if not.
 expandResponseFileArgs() {
     if test -e "@out@/nix-support/expand-response-files"; then
         for arg in "$@"; do
             if test "${arg:0:1}" = "@" -a -e "${arg:1}"; then
                 eval "$("@out@/nix-support/expand-response-files" "$@")"
-                return 0
+                responseFileArgsExpanded=1
+                return
             fi
         done
     fi
     params=("$@")
-    return 1
+    responseFileArgsExpanded=0
 }
 
 # Poor man's character escaping of ' and \, because we don't have sed available.
@@ -65,10 +67,16 @@ escapeResponseFileArg() {
 # Run command (passed as the first argument) with the arguments afterwards put
 # into a temporary file which then is appended with @tempfale to the command and
 # remove the temporary file afterwards.
+#
+# NOTE: This uses the global $responseFileArgsExpanded set by the function
+# expandResponseFileArgs() to determine if it's really necessary to create a
+# temporary response file.
 runWithExpandedArgs() {
     local program="$1"
     shift
-    if local response="$(mktemp --tmpdir build-response.XXXXXXXXXX)"; then
+    if test $responseFileArgsExpanded -eq 1 &&
+       local response="$(mktemp --tmpdir build-response.XXXXXXXXXX)"
+    then
         trap "@coreutils@/bin/rm -f '$response'" EXIT
         for arg in "$@"; do
             echo -E "'$(escapeResponseFileArg "$arg")'" >> "$response"
