From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add makeDynamicLinks and its comments
Date: Sat, 11 Apr 2020 11:39:58 +0000
Message-ID: <84985.patch.ee9da4ffc264@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985/commits/ee9da4ffc2643ca623cde9ea1750a8ec8e18717d
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index ac22f903c9b5..02fe25f80d4d 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -383,11 +383,29 @@ stdenv.mkDerivation ({
       mv tmp "$d"
     done
 
-    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
-      for lib in "$d/"*.{dylib,so}; do
-        ln -s "$lib" "$dynamicLinksDir"
+    makeDynamicLinks () {
+      for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
+        for lib in "$d/"*.{dylib,so} ; do
+          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylink or *.so' including '*'
+          # [ -f "$lib" ] checks if the matched path is available.
+          if [ -f "$lib" ] ; then
+            local linkPath="$dynamicLinksDir/$(basename "$lib")"
+            if [ -e "$linkPath" ]; then
+              # link already exists! but maybe that's OK
+              if [ ! -L "$linkPath" ] || [ "$(readlink "$linkPath")" != "$lib" ]; then
+                echo >&2 "error: failed to create symbolic link $linkPath: file exists"
+                exit 1
+              fi
+            else
+              ln -s "$lib" "$linkPath"
+            fi
+          fi
+        done
       done
-    done
+    }
+
+    makeDynamicLinks
+
     # Edit the local package DB to reference the links directory.
     for f in "$packageConfDir/"*.conf; do
       sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," "$f"
