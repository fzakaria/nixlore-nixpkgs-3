From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add a comment of makeDynamicLinks, and fix readlink
Date: Sat, 11 Apr 2020 11:39:59 +0000
Message-ID: <84985.patch.ca22a657b21e@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985/commits/ca22a657b21e28208b8e37f4f72ef3dbcaaa026a
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 02fe25f80d4d..49946ace1484 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -383,17 +383,24 @@ stdenv.mkDerivation ({
       mv tmp "$d"
     done
 
+    # This function makes the links of shared libraries this package uses,
+    # and it avoids creating duplicate links for the same file.
+    # $packageConfDir has conf files for each haskell package this package uses.
+    # There are the links of shared libraries in dynamic-library-dirs of $packageConfDir.
+    # The links are duplicated in some haskell packages.
     makeDynamicLinks () {
       for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
         for lib in "$d/"*.{dylib,so} ; do
-          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylink or *.so' including '*'
+          # When '*.{dylib,so}' does not match anything, '*.{dylib,so}' becomes '*.dylib or *.so' including '*'
           # [ -f "$lib" ] checks if the matched path is available.
           if [ -f "$lib" ] ; then
             local linkPath="$dynamicLinksDir/$(basename "$lib")"
             if [ -e "$linkPath" ]; then
               # link already exists! but maybe that's OK
-              if [ ! -L "$linkPath" ] || [ "$(readlink "$linkPath")" != "$lib" ]; then
+              if [ ! -L "$linkPath" ] || [ "$(readlink -f "$linkPath")" != "$(readlink -f "$lib")" ]; then
                 echo >&2 "error: failed to create symbolic link $linkPath: file exists"
+                echo >&2 "       source file: $lib : $(readlink -f "$lib")"
+                echo >&2 "       destination link: $linkPath : $(readlink -f "$linkPath")"
                 exit 1
               fi
             else
