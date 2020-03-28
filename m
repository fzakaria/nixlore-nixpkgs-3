From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] Add makeDynamicLinks and its comments
Date: Sat, 28 Mar 2020 16:03:42 +0000
Message-ID: <83605.patch.e3fb3b0f6379@nixpkgs.nixlore.dev>
In-Reply-To: <83605@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605/commits/e3fb3b0f63794147c42e686400f0a15a0568e385
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 48324b708111..60c6b7904460 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -383,19 +383,28 @@ stdenv.mkDerivation ({
       mv tmp "$d"
     done
 
-    listDynamicLinks () {
+    makeDynamicLinks () {
       for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
         for lib in "$d/"*.{dylib,so} ; do
+          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylink or *.so' including '*'
+          # [ -f "$lib" ] checks if the matched path is available.
           if [ -f "$lib" ] ; then
-            echo "$lib"
+            local linkPath="$dynamicLinksDir/$(basename "$lib")"
+            if [ -e "$linkPath" ]; then
+              # link already exists! but maybe that's OK
+              if [ ! -l "$linkPath" ] || [ "$(readlink "$linkPath")" != "$lib" ]; then
+                echo >&2 "error: failed to create symbolic link $linkPath: file exists"
+                exit 1
+              fi
+            else
+              ln -s "$lib" "$linkPath"
+            fi
           fi
         done
       done
     }
 
-    for lib in $(listDynamicLinks | sort | uniq) ; do
-      ln -s "$lib" "$dynamicLinksDir"
-    done
+    makeDynamicLinks
 
     # Edit the local package DB to reference the links directory.
     for f in "$packageConfDir/"*.conf; do
