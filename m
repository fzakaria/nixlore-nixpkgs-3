From: "Taahir Ahmed" <ahmed.taahir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Mon, 24 Apr 2017 16:27:41 +0000
Message-ID: <25184.patch.a190c372f4c2@nixpkgs.nixlore.dev>
In-Reply-To: <25184@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184/commits/a190c372f4c2a5885d11f6fc1e11761ab7903bf5
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, the python wrapper utility had several deficiencies:

  * It would attempt to wrap non-executable files (`.pyc` files, for
    example).
  * It would ignore all files in subdirectories of `$srcstore/bin`.

Now, the python wrapper utility will wrap all executable files in the
directory hierarchy rooted at `$srcstore/bin`.  In addition, it will
not attempt to wrap non-executable files.
---
 .../interpreters/python/wrapper.nix           | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index b4bd532dc1d9..5986001ee495 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -23,17 +23,29 @@ let
       fi
       mkdir -p "$out/bin"
 
-      for path in ${stdenv.lib.concatStringsSep " " paths}; do
-        if [ -d "$path/bin" ]; then
-          cd "$path/bin"
-          for prg in *; do
-            if [ -f "$prg" ]; then
-              rm -f "$out/bin/$prg"
-              makeWrapper "$path/bin/$prg" "$out/bin/$prg" --set PYTHONHOME "$out"
-            fi
+      # Generate new wrapper scripts for the all the executables found in our
+      # dependencies.  These wrapper scripts force PYTHONHOME to point to the
+      # new package we are creating.
+      #
+      # This ends up generating wrappers for both the original executables and
+      # the pre-existing wrapper scripts.  Only the wrappers for the original
+      # executables will be used, so it doesn't hurt anything --- it's just a
+      # little distressing.
+      #
+      # The "wrapped wrappers" will not function correctly, since they might
+      # immediately set PYTHONHOME to be something else.
+      srcstores=(${stdenv.lib.concatStringsSep " " paths})
+      for srcstore in "''${srcstores[@]}"; do
+        if [[ -d "$srcstore"/bin ]]; then
+          find "$srcstore"/bin -type f -executable -print0 \
+          | while IFS= read -d "" srcfile; do
+            dstfile="$out/bin/$(basename $srcfile)"
+            rm -f $dstfile
+            makeWrapper "$srcfile" "$dstfile" --set PYTHONHOME "$out"
           done
         fi
       done
+
     '' + postBuild;
 
     passthru.env = stdenv.mkDerivation {
