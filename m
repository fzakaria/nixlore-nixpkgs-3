From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gcc-wrapper: Rename runWithExpandedArgs.
Date: Mon, 18 Aug 2014 09:48:36 +0000
Message-ID: <3654.patch.7f0d9fc56b1f@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/7f0d9fc56b1f7bab72e02a590599b14f9a9d8127
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now being called runWithUnexpandedArgs, it actually matches
expandResponseFileArgs with its naming scheme, as it is doing more or
less the opposite.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh | 4 ++--
 pkgs/build-support/gcc-wrapper/ld-wrapper.sh  | 2 +-
 pkgs/build-support/gcc-wrapper/utils.sh       | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index 296041f67151..8338cf8e1834 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -141,9 +141,9 @@ fi
 # `-B' flags, since they confuse some programs.  Deep bash magic to
 # apply grep to stderr (by swapping stdin/stderr twice).
 if test -z "$NIX_GCC_NEEDS_GREP"; then
-    runWithExpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]}
+    runWithUnexpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]}
 else
-    (runWithExpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]} 3>&2 2>&1 1>&3- \
+    (runWithUnexpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]} 3>&2 2>&1 1>&3- \
         | (grep -v 'file path prefix' || true); exit ${PIPESTATUS[0]}) 3>&2 2>&1 1>&3-
     exit $?
 fi    
diff --git a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
index 2ab513baeabf..c3d0570a9167 100644
--- a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
@@ -163,5 +163,5 @@ if test -n "$NIX_LD_WRAPPER_EXEC_HOOK"; then
     source "$NIX_LD_WRAPPER_EXEC_HOOK"
 fi
 
-runWithExpandedArgs @ld@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
+runWithUnexpandedArgs @ld@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
 exit $?
diff --git a/pkgs/build-support/gcc-wrapper/utils.sh b/pkgs/build-support/gcc-wrapper/utils.sh
index 4c90b3dbe114..3ca4b45ee298 100644
--- a/pkgs/build-support/gcc-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-wrapper/utils.sh
@@ -71,7 +71,7 @@ escapeResponseFileArg() {
 # NOTE: This uses the global $responseFileArgsExpanded set by the function
 # expandResponseFileArgs() to determine if it's really necessary to create a
 # temporary response file.
-runWithExpandedArgs() {
+runWithUnexpandedArgs() {
     local program="$1"
     shift
     if test $responseFileArgsExpanded -eq 1 &&
