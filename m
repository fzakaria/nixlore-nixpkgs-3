From: =?utf-8?q?Janne_He=C3=9F?= <jannehess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/auto-patchelf: Fix runtimeDependencies
Date: Wed, 16 May 2018 15:34:07 +0000
Message-ID: <40598.patch.935d906be175@nixpkgs.nixlore.dev>
In-Reply-To: <40598@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598/commits/935d906be1759d42c34e345cf62d773f1f28d0df
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old code was just adding the runtimeDependencies to the rpath
of each binary. It did, however, not check those directories for
library files, so the search would fail if you didn't specify all
dependencies as native build inputs.
This commit changes that behaviour by adding the lib directories
to the search path and search them for the .so files instead of
blindly adding them to the rpath
---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 5d8cda3c3699..70ef42c0acad 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -103,11 +103,6 @@ autoPatchelfFile() {
     local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
     if isExecutable "$toPatch"; then
         patchelf --set-interpreter "$interpreter" "$toPatch"
-        if [ -n "$runtimeDependencies" ]; then
-            for dep in $runtimeDependencies; do
-                rpath="$rpath${rpath:+:}$dep/lib"
-            done
-        fi
     fi
 
     echo "searching for dependencies of $toPatch" >&2
@@ -156,6 +151,14 @@ autoPatchelf() {
     cachedDependencies+=(
         $(find "$prefix" \! -type d \( -name '*.so' -o -name '*.so.*' \))
     )
+    # Also add all runtime dependencies
+    if [ -n "$runtimeDependencies" ]; then
+        for dep in $runtimeDependencies; do
+            cachedDependencies+=(
+                $(find "$dep/lib" \! -type d \( -name '*.so' -o -name '*.so.*' \))
+            )
+        done
+    fi
     local elffile
 
     # Here we actually have a subshell, which also means that
