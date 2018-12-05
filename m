From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Wed, 05 Dec 2018 20:59:28 +0000
Message-ID: <51588.patch.d020c6290bfb@nixpkgs.nixlore.dev>
In-Reply-To: <51588@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588/commits/d020c6290bfb27906d6f1902f0c64b17d469e9b5
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/auto-patchelf.sh              | 46 +++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)
 mode change 100644 => 100755 pkgs/build-support/setup-hooks/auto-patchelf.sh

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
old mode 100644
new mode 100755
index 5bedd1a9f9ca..59e6388d061a
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -96,12 +96,51 @@ findDependency() {
     return 1
 }
 
+# As with dependencies, we also cache interpreters per-architecture to avoid
+# extra searches.
+declare -gA interpCache
+declare -gi interpCacheInitialised=0
+declare -g foundInterpreter
+
+# Search through the interpreters declared by $NIX_CC for one matching a given
+# machine architecture. For multilib stdenvs, $NIX_CC contains mutiple
+# 'nix-support/dynamic-linker*' entries, each pointing to an interpreter for a
+# supported architecture.
+findInterpreter() {
+    local arch="$1" ld interp interpArch
+
+    if [ $interpCacheInitialised -eq 0 ]; then
+        for ld in "$NIX_CC/nix-support/dynamic-linker"*; do
+            interp="$(< "$ld")" || continue
+            interpArch="$(getSoArch "$interp")"
+            interpCache["$interpArch"]="$interp"
+        done
+        interpCacheInitialised=1
+    fi
+
+    foundInterpreter="${interpCache["$arch"]}"
+    [ ! -z "$foundInterpreter" ]
+}
+
 autoPatchelfFile() {
     local dep rpath="" toPatch="$1"
+    local arch="$(getSoArch "$toPatch")"
+
+    local -i interpNotFound=0
 
-    local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
     if isExecutable "$toPatch"; then
-        patchelf --set-interpreter "$interpreter" "$toPatch"
+        # In case the executable is for a non-native architecture, search
+        # for a suitable interpreter to patch.
+        echo "searching for interpreter of $toPatch" >&2
+        echo -n "  $arch -> "
+        if findInterpreter "$arch"; then
+            echo "found: $foundInterpreter"
+            patchelf --set-interpreter "$foundInterpreter" "$toPatch"
+        else
+            echo "not found (in ${!interpCache[@]})" >&2
+            interpNotFound=1
+        fi
+
         if [ -n "$runtimeDependencies" ]; then
             for dep in $runtimeDependencies; do
                 rpath="$rpath${rpath:+:}$dep/lib"
@@ -127,7 +166,7 @@ autoPatchelfFile() {
 
     for dep in $missing; do
         echo -n "  $dep -> " >&2
-        if findDependency "$dep" "$(getSoArch "$toPatch")"; then
+        if findDependency "$dep" "$arch"; then
             rpath="$rpath${rpath:+:}${foundDependency%/*}"
             echo "found: $foundDependency" >&2
         else
@@ -140,6 +179,7 @@ autoPatchelfFile() {
     # the stdenv setup script is run with set -e. The actual error is emitted
     # earlier in the previous loop.
     [ $depNotFound -eq 0 ]
+    [ $interpNotFound -eq 0 ]
 
     if [ -n "$rpath" ]; then
         echo "setting RPATH to: $rpath" >&2
