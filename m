From: "Lilly" <me@lillycham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setup-hooks/strip: give each process many small files
Date: Wed, 30 Dec 2026 13:15:51 +0000
Message-ID: <609421.patch.dcf700c2dd3c@nixpkgs.nixlore.dev>
In-Reply-To: <609421@nixpkgs.nixlore.dev>
References: <609421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609421/commits/dcf700c2dd3c9f8982b59b89448a14cac86a6996
X-GitHub-Login: lillycham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling `strip` once per file can cause significant startup overhead,
especially on Darwin. This is particularly problematic on packages with
many non-object files, such as those with a large `node_modules` tree.

Batch files up to 1MiB into groups of 100 per `strip` call, while
processing large files individually to keep parallelism when stripping
large binaries.

With LLVM <21, we fall back to one file at a time as older versions of
LLVM strip stop at the first file they cannot read.

With `deepseek-harness` on Linux, this reduces time spent on `strip`
from 100s to around 10s on 4 cores. Error handling and inode-based dedup
are preserved.

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/build-support/setup-hooks/strip.sh | 61 ++++++++++++++++++-------
 1 file changed, 44 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
index c0553c05ef99..922f5f0ee6ad 100644
--- a/pkgs/build-support/setup-hooks/strip.sh
+++ b/pkgs/build-support/setup-hooks/strip.sh
@@ -72,26 +72,53 @@ stripDirs() {
 
     if [ -n "${paths}" ]; then
         echo "stripping (with command $cmd and flags $stripFlags) in$paths"
-        local striperr
-        striperr="$(mktemp --tmpdir="$TMPDIR" 'striperr.XXXXXX')"
-        # Make sure we process files only once. `strip`ping the same file through different
-        # links in parallel can corrupt it:
-        #   https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657072039
+        local tmpDir striperr list maxFiles exit_code some
+        tmpDir="$(mktemp -d --tmpdir="$TMPDIR" 'strip.XXXXXX')"
+        striperr="$tmpDir/striperr"
+
+        # Most files in some packages (for example those with a node_modules tree) are not
+        # object files, and starting `strip` costs far more than having it reject a small file.
+        # So give each process many small files, but only one large file, so that large
+        # libraries are still stripped in parallel.
 
         # Do not strip lib/debug. This is a directory used by setup-hooks/separate-debug-info.sh.
         # Print out each file's device and inode (which will be the same if two files are hardlinked
-        # or are the same file found through different symlinks), followed by its path...
-        find $paths -type f "${excludeFlags[@]}" -a '!' -path "$prefix/lib/debug/*" -printf '%D-%i,%p\0' |
-            # ... sort/uniq by device/inode, then cut them out and keep the path, ...
-            sort -t, -k1,1 -u -z | cut -d, -f2- -z |
-            # and finally strip each unique path in parallel.
-            xargs -r -0 -n1 -P "$NIX_BUILD_CORES" -- $cmd $stripFlags 2>"$striperr" || exit_code=$?
-        # xargs exits with status code 123 if some but not all of the
-        # processes fail. We don't care if some of the files couldn't
-        # be stripped, so ignore specifically this code.
-        [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" 1>&2 && exit 1)
-
-        rm "$striperr"
+        # or are the same file found through different symlinks), followed by its path.
+        local -r format='%D-%i,%p\0'
+        find $paths -type f "${excludeFlags[@]}" -a '!' -path "$prefix/lib/debug/*" \
+            '(' -size +1024k -fprintf "$tmpDir/large" "$format" -o -fprintf "$tmpDir/small" "$format" ')'
+
+        # Some versions of `strip` (LLVM before 21) stop at the first file that they cannot read,
+        # and would silently skip the rest of a batch. So see if `strip` gets to the second of two
+        # such files, and use one file per process if not. For a few files this is not worth it.
+        local smallMaxFiles=1
+        mapfile -d '' -n 8 some < "$tmpDir/small"
+        if (( ${#some[@]} == 8 )); then
+            echo "not an object file" | tee "$tmpDir/bad1" > "$tmpDir/bad2"
+            if [[ "$($cmd $stripFlags "$tmpDir/bad1" "$tmpDir/bad2" 2>&1 || true)" = *"$tmpDir/bad2"* ]]; then
+                smallMaxFiles=100
+            fi
+        fi
+
+        for list in small large; do
+            [[ -s "$tmpDir/$list" ]] || continue
+            if [[ "$list" = small ]]; then maxFiles=$smallMaxFiles; else maxFiles=1; fi
+            exit_code=
+
+            # Make sure we process files only once. `strip`ping the same file through different
+            # links in parallel can corrupt it:
+            #   https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657072039
+            # So sort/uniq by device/inode, then cut them out and keep the path, ...
+            sort -t, -k1,1 -u -z "$tmpDir/$list" | cut -d, -f2- -z |
+                # and finally strip each unique path in parallel.
+                xargs -r -0 -n"$maxFiles" -P "$NIX_BUILD_CORES" -- $cmd $stripFlags 2>"$striperr" || exit_code=$?
+            # xargs exits with status code 123 if some but not all of the
+            # processes fail. We don't care if some of the files couldn't
+            # be stripped, so ignore specifically this code.
+            [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" 1>&2 && exit 1)
+        done
+
+        rm -r "$tmpDir"
         # 'strip' does not normally preserve archive index in .a files.
         # This usually causes linking failures against static libs like:
         #   ld: ...-i686-w64-mingw32-stage-final-gcc-13.0.0-lib/i686-w64-mingw32/lib/libstdc++.dll.a:
