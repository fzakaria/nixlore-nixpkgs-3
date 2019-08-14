From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] autoPatchelfHook: fixup mistakes
Date: Wed, 14 Aug 2019 12:53:47 +0000
Message-ID: <66620.patch.9d1f085138cd@nixpkgs.nixlore.dev>
In-Reply-To: <66620@nixpkgs.nixlore.dev>
References: <66620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66620/commits/9d1f085138cd0d2752f5126407698a6193ed0f89
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index c42a219482a0..4de9ecd05bf5 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -103,15 +103,16 @@ autoPatchelfFile() {
 
     if isExecutable "$toPatch"; then
         # Find a suitable interpreter
-        echo "searching an interpreted for $toPatch"
+        echo "searching an interpreter for $toPatch"
         local interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
         if [ "$(getSoArch "$toPatch")" != $(getSoArch "$interpreter") ]; then
             # try to find another interpreter
             local interpreter32="$(< "$NIX_CC/nix-support/dynamic-linker-m32")"
-            if [ -n $interpreter32 -a "$(getSoArch "$toPatch")" = $(getSoArch "$interpreter32") ]; then
+            if [ -n "$interpreter32" ]
+            && [ "$(getSoArch "$toPatch")" = "$(getSoArch "$interpreter32")" ]; then
                 interpreter=${interpreter32}
             else
-                echo "No interpreter found for arch $(getSoArch "$toPatch") needed by '$dep'" >&2
+                echo "No interpreter found for arch $(getSoArch "$toPatch") needed by '$toPatch'" >&2
                 false
             fi
         fi
