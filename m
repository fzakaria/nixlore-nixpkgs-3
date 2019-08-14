From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] autoPatchelfHook: find linkers in dependencies
Date: Wed, 14 Aug 2019 12:53:49 +0000
Message-ID: <66620.patch.b73d43122e6f@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620/commits/b73d43122e6fdb49df2edd67fce159d76aefed7b
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 6cc2dc9908b0..9d846a8a0a2d 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -1,7 +1,14 @@
 declare -a autoPatchelfLibs
+declare -a autoPatchelfLinkers
 
 gatherLibraries() {
     autoPatchelfLibs+=("$1/lib")
+    if [ -f "$1/nix-support/dynamic-linker" ]; then
+        autoPatchelfLinkers+=("$1/nix-support/dynamic-linker")
+    fi
+    if [ -f "$1/nix-support/dynamic-linker-m32" ]; then
+        autoPatchelfLinkers+=("$1/nix-support/dynamic-linker-m32")
+    fi
 }
 
 addEnvHooks "$targetOffset" gatherLibraries
@@ -100,9 +107,10 @@ findDependency() {
 
 patchElfInterpreter() {
     local toPatch=$1
-    local paths=( \
+    local linkers=( \
         "$NIX_CC/nix-support/dynamic-linker" \
         "$NIX_CC/nix-support/dynamic-linker-m32" \
+        "${autoPatchelfLinkers[@]}" \
     )
 
     echo "searching an '$(getSoArch "$toPatch")' interpreter for $toPatch" >&2
@@ -118,7 +126,7 @@ patchElfInterpreter() {
         return
     done
 
-    echo "error: no interpreter found for arch $(getSoArch "$toPatch") needed by '$toPatch'" >&2
+    echo "error: no '$(getSoArch "$toPatch")' interpreter found but one is required for '$toPatch'" >&2
     false
 }
 
