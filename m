From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnetCorePackages.patchNupkgs: fix patching race
Date: Thu, 17 Dec 2026 19:59:16 +0000
Message-ID: <603906.patch.cb1da52bffe3@nixpkgs.nixlore.dev>
In-Reply-To: <603906@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906/commits/cb1da52bffe3b66075ead428d7db62d438efc71b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concurrent patching was allowed to happen because the output file would
always be atomically replaced with a patched version. This breaks ilc,
because if it's replaced while running, it's unable to find its own
path, and can't load shared libraries from the executable dir.
---
 .../compilers/dotnet/patch-nupkgs.nix         | 57 ++++++++++++-------
 1 file changed, 35 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
index ca830830b495..9b00a0128155 100644
--- a/pkgs/development/compilers/dotnet/patch-nupkgs.nix
+++ b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
@@ -44,23 +44,35 @@ writeShellScriptBin "patch-nupkgs" (
   ''
     set -euo pipefail
     shopt -s nullglob
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     isELF() {
-        local fn="$1"
-        local fd
-        local magic
-        exec {fd}< "$fn"
-        read -r -n 4 -u "$fd" magic
-        exec {fd}<&-
-        if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
+      local fn="$1"
+      local fd
+      local magic
+      exec {fd}< "$fn"
+      read -r -n 4 -u "$fd" magic
+      exec {fd}<&-
+      if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
     }
-    cd "$1"
   ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for x in */* */*; do
+  + ''
+    cd "$1"
+    for x in */*; do
       # .nupkg.metadata is written last, so we know the packages is complete
       [[ -d "$x" ]] && [[ -f "$x"/.nupkg.metadata ]] \
         && [[ ! -f "$x"/.nix-patched ]] || continue
+      while true; do
+        mkdir -- "$x"/.nix-patching && break || sleep 0.1
+      done
+      [[ ! -f "$x"/.nix-patched ]] || {
+        rmdir -- "$x"/.nix-patching
+        continue
+      }
       echo "Patching package $x"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    #
       find "$x" -type f -print0 | while IFS= read -rd "" p; do
         if [[ "$p" != *.nix-patched ]] \
           && isELF "$p" \
@@ -90,20 +102,21 @@ writeShellScriptBin "patch-nupkgs" (
           mv "$tmp" "$p"
         fi
       done
-      touch "$x"/.nix-patched
-    done
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for x in microsoft.dotnet.ilcompiler/*; do
-      # .nupkg.metadata is written last, so we know the packages is complete
-      [[ -d "$x" ]] && [[ -f "$x"/.nupkg.metadata ]] \
-        && [[ ! -f "$x"/.nix-patched-ilcompiler ]] || continue
-      echo "Patching package $x"
-      pushd "$x"
-      sed -i 's: -no_code_signature_warning::g' build/Microsoft.NETCore.Native.targets
-      sed -i 's:Include="-ld_classic"::g' build/Microsoft.NETCore.Native.Unix.targets
-      touch .nix-patched-ilcompiler
-      popd
+    #
+      if [[ x == microsoft.dotnet.ilcompiler/* ]]; then
+        pushd "$x"
+        sed -i 's: -no_code_signature_warning::g' build/Microsoft.NETCore.Native.targets
+        sed -i 's:Include="-ld_classic"::g' build/Microsoft.NETCore.Native.Unix.targets
+        touch .nix-patched-ilcompiler
+        popd
+      fi
+  ''
+  + ''
+      touch "$x"/.nix-patched
+      rmdir -- "$x"/.nix-patching
     done
   ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ""
 )
