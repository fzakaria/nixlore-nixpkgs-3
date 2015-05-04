From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 03:38:11 +0000
Message-ID: <7681.patch.58c48f574df6@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681/commits/58c48f574df60ba705c0a0e1137c7f185ea810ed
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/patch-headers.sh              | 75 +++++++++++++++++++
 pkgs/stdenv/generic/default.nix               |  1 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/patch-headers.sh

diff --git a/pkgs/build-support/setup-hooks/patch-headers.sh b/pkgs/build-support/setup-hooks/patch-headers.sh
new file mode 100644
index 000000000000..e96495602990
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-headers.sh
@@ -0,0 +1,75 @@
+# This setup hook causes the fixup phase to rewrite all header
+# system includes to be rewritten to absolute paths.  E.g.,
+# #include <stdint.h> will be rewritten to /nix/store/<hash>-some-glibc/include/stdint.h.
+# TODO: Fix absolute paths to headers for cc and libc
+
+fixupOutputHooks+=('if [ -z "$dontPatchHeaders" ]; then patchHeaders "$prefix"; fi')
+
+patchHeaders() {
+    local dir="$1"
+
+    # Check to see if we even have headers
+    [ ! -d $dir/include ] && return 0
+
+    header "patching header files in $dir"
+
+    # Figure out what system header directories are available
+    local extractHeaders='i{print;i=0} /-isystem/{i=1}; /-I/{print substr($0,3)}'
+    local includeDirs=()
+    readarray -t includeDirs <<< "$(echo "$NIX_CFLAGS_COMPILE" | \
+      tr ' ' '\n' | awk "${extractHeaders}")"
+
+    # We must include ourself as a system directory
+    includeDirs+=("$dir/include")
+
+    # Iterate over every file and replace headers
+    rm -f $TMPDIR/patch-headers.awk
+    for file in $(find $dir/include -type f); do
+      # Build the script awk uses to fix headers
+      echo '{' > $TMPDIR/patch-headers.awk
+      local headerTuples
+      readarray -t headerTuples <<< \
+        "$(sed -n 's,.*\(#include \(<\|"\)\([^/>][^>]*\)\(>\|"\)\).*,\3 \1,p' $file)"
+      for headerTuple in "${headerTuples[@]}"; do
+        [ -z "$headerTuple" ] && continue
+        local header="$(echo "$headerTuple" | cut -d' ' -f1)"
+        local includeStmt="$(echo "$headerTuple" | cut -d' ' -f2-)"
+
+        # If we are not doing a system include the include can
+        # reside relative to the current working directory of the
+        # header we are fixing.
+        local canReferToPwd=0
+        if echo "$includeStmt" | grep -q '#include "'; then
+          canReferToPwd=1
+          includeDirs+=("$(dirname "$file")")
+        fi
+
+        # Determine which include path holds the header
+        # we are trying to include
+        local absolute=""
+        for includeDir in "${includeDirs[@]}"; do
+          local tmpName="$(readlink -f "$includeDir/$header")"
+          [ -f "$tmpName" ] && absolute="$tmpName"
+        done
+
+        # Unroll the includeDirs array if we added a cwd
+        if [ "$canReferToPwd" -eq "1" ]; then
+          includeDirs=("${includeDirs[@]:0:${#includeDirs[@]}-1}")
+        fi
+
+        # Generate the expression used for fixing the header file
+        if [ -n "$absolute" ]; then
+          local escapedInclude="$(echo "$includeStmt" | sed 's,/,\\/,g')"
+          echo "\$0=gensub(/$escapedInclude/,\"#include \\\"$absolute\\\"\",\"g\",\$0); " \
+            >> $TMPDIR/patch-headers.awk
+        fi
+      done
+      echo 'print $0}' >> $TMPDIR/patch-headers.awk
+
+      awk -f $TMPDIR/patch-headers.awk $file > $TMPDIR/patch-headers.out
+      mv $TMPDIR/patch-headers.out $file
+      rm $TMPDIR/patch-headers.awk
+    done
+
+    stopNest
+}
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 7efd2ead2f8f..d615b1910b02 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -73,6 +73,7 @@ let
     [ ../../build-support/setup-hooks/move-docs.sh
       ../../build-support/setup-hooks/compress-man-pages.sh
       ../../build-support/setup-hooks/strip.sh
+      ../../build-support/setup-hooks/patch-headers.sh
       ../../build-support/setup-hooks/patch-shebangs.sh
       ../../build-support/setup-hooks/move-sbin.sh
       ../../build-support/setup-hooks/move-lib64.sh
