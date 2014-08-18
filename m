From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gcc-wrapper: Put arguments into a response file.
Date: Mon, 18 Aug 2014 09:48:34 +0000
Message-ID: <3654.patch.1b8eaba3ddb7@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/1b8eaba3ddb769692ca165a4648eb2267622fd20
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creates a response file with arguments encoded as "'$escapedArg'" and
separated by newlines.

The current integration now _always_ creates a response file, because we
don't yet check whether the input actually contained a response file in
the first place.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh |  4 +-
 pkgs/build-support/gcc-wrapper/ld-wrapper.sh  |  3 +-
 pkgs/build-support/gcc-wrapper/utils.sh       | 42 +++++++++++++++++++
 3 files changed, 46 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index da337d5a153e..f0e4dfa2eaf3 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -142,9 +142,9 @@ fi
 # `-B' flags, since they confuse some programs.  Deep bash magic to
 # apply grep to stderr (by swapping stdin/stderr twice).
 if test -z "$NIX_GCC_NEEDS_GREP"; then
-    @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]}
+    runWithExpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]}
 else
-    (@gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]} 3>&2 2>&1 1>&3- \
+    (runWithExpandedArgs @gccProg@ ${extraBefore[@]} "${params[@]}" ${extraAfter[@]} 3>&2 2>&1 1>&3- \
         | (grep -v 'file path prefix' || true); exit ${PIPESTATUS[0]}) 3>&2 2>&1 1>&3-
     exit $?
 fi    
diff --git a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
index 7aebe6c0510f..b08c7b25f4b7 100644
--- a/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/ld-wrapper.sh
@@ -164,4 +164,5 @@ if test -n "$NIX_LD_WRAPPER_EXEC_HOOK"; then
     source "$NIX_LD_WRAPPER_EXEC_HOOK"
 fi
 
-exec @ld@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
+runWithExpandedArgs @ld@ ${extraBefore[@]} "${params[@]}" ${extra[@]}
+exit $?
diff --git a/pkgs/build-support/gcc-wrapper/utils.sh b/pkgs/build-support/gcc-wrapper/utils.sh
index b3e00406f88b..a74abb620283 100644
--- a/pkgs/build-support/gcc-wrapper/utils.sh
+++ b/pkgs/build-support/gcc-wrapper/utils.sh
@@ -41,3 +41,45 @@ expandResponseFileArgs() {
     params=("$@")
     return 1
 }
+
+# Poor man's character escaping of ' and \, because we don't have sed available.
+# Roughly does the same as sed -e 's/[\\'\'']/\\&/g'.
+escapeResponseFileArg() {
+    local input="$1"
+    local output=""
+    local i=0
+
+    while [ $i -lt ${#input} ]; do
+        if [[ ${input:$i} =~ ([^\\\']*)([\\\']) ]]; then #'])]]# Vim workaround
+            output="$output${BASH_REMATCH[1]}\\${BASH_REMATCH[2]}"
+            i=$(($i + ${#BASH_REMATCH}))
+        else
+            output="$output${input:$i}"
+            break
+        fi
+    done
+
+    echo "$output"
+}
+
+# Run command (passed as the first argument) with the arguments afterwards put
+# into a temporary file which then is appended with @tempfale to the command and
+# remove the temporary file afterwards.
+runWithExpandedArgs() {
+    local program="$1"
+    shift
+    if local response="$(mktemp --tmpdir build-response.XXXXXXXXXX)"; then
+        trap "@coreutils@/bin/rm -f '$response'" EXIT
+        for arg in "$@"; do
+            echo -E "'$(escapeResponseFileArg "$arg")'" >> "$response"
+        done
+        "$program" "@$response"
+        ret=$?
+        @coreutils@/bin/rm -f "$response"
+        trap - EXIT
+    else
+        "$program" "$@"
+        ret=$?
+    fi
+    return $ret
+}
