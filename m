From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] autoPatchelfHook: search a valid interpreter, or fail
Date: Wed, 14 Aug 2019 12:53:46 +0000
Message-ID: <66620.patch.aa7c21430c8f@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620/commits/aa7c21430c8fd712e565bd4a54fd4bb2736d65bf
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 6af8eb1aed99..c42a219482a0 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -101,8 +101,22 @@ findDependency() {
 autoPatchelfFile() {
     local dep rpath="" toPatch="$1"
 
-    local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
     if isExecutable "$toPatch"; then
+        # Find a suitable interpreter
+        echo "searching an interpreted for $toPatch"
+        local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
+        if [ "$(getSoArch "$toPatch")" != $(getSoArch "$interpreter") ]; then
+            # try to find another interpreter
+            local interpreter32="$(< "$NIX_CC/nix-support/dynamic-linker-m32")"
+            if [ -n $interpreter32 -a "$(getSoArch "$toPatch")" = $(getSoArch "$interpreter32") ]; then
+                interpreter=${interpreter32}
+            else
+                echo "No interpreter found for arch $(getSoArch "$toPatch") needed by '$dep'" >&2
+                false
+            fi
+        fi
+        echo "found interpreter '$interpreter' for '$toPatch'" >&2
+
         patchelf --set-interpreter "$interpreter" "$toPatch"
         if [ -n "$runtimeDependencies" ]; then
             for dep in $runtimeDependencies; do
