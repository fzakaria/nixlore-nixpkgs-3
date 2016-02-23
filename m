From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchelf: fix syntax error during bootstrap
Date: Tue, 23 Feb 2016 16:57:36 +0000
Message-ID: <13395.patch.008898e2611b@nixpkgs.nixlore.dev>
In-Reply-To: <13395@nixpkgs.nixlore.dev>
References: <13395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13395/commits/008898e2611b952ed40ad0e7a86d1bb284b1ece0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes regression after d71a4851e8a2ef52f6d806d65822290cdbae8804
---
 pkgs/development/tools/misc/patchelf/setup-hook.sh | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/patchelf/setup-hook.sh b/pkgs/development/tools/misc/patchelf/setup-hook.sh
index 03b6f362a779..9746818fbb7f 100644
--- a/pkgs/development/tools/misc/patchelf/setup-hook.sh
+++ b/pkgs/development/tools/misc/patchelf/setup-hook.sh
@@ -5,15 +5,16 @@
 fixupOutputHooks+=('if [ -z "$dontPatchELF" ]; then patchELF "$prefix"; fi')
 
 patchELF() {
-    header "shrinking RPATHs of ELF executables and libraries in $prefix"
-
+    local dir=$1
     local i
-    while IFS= read -r -d $'\0' i; do
+    header "shrinking RPATHs of ELF executables and libraries in $dir"
+
+    find "$dir" -type f -print0 | while IFS= read -r -d $'\0' i; do
         if [[ "$i" =~ .build-id ]]; then continue; fi
         if ! isELF "$i"; then continue; fi
         echo "shrinking $i"
         patchelf --shrink-rpath "$i" || true
-    done < <(find "$prefix" -type f -print0)
+    done
 
     stopNest
 }
