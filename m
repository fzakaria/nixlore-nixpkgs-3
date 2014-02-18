From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: Added makeSymlinks function
Date: Tue, 18 Feb 2014 08:56:55 +0000
Message-ID: <1772.patch.d41c4a0b8dd8@nixpkgs.nixlore.dev>
In-Reply-To: <1772@nixpkgs.nixlore.dev>
References: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772/commits/d41c4a0b8dd83c8753f878572e992cf4700d2b22
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have refractored things a little bit. We need a function that would symlink
a bunch of files (ex. created with writeText) to a folder. What `environemnt.etc`
uses looks like a fit, because it has really nice syntax where you can specify
`source`, `target` and `mode` so i generalize its functionality. I also added
support for providing only derivation in a list of files to symlink
where name is used as a `target` (usefull in a case if you use `writeText`).
---
 nixos/modules/system/etc/etc.nix             | 13 ++----
 nixos/modules/system/etc/make-etc.sh         | 42 ------------------
 pkgs/build-support/make-symlinks/builder.sh  | 46 +++++++++++++++++---
 pkgs/build-support/make-symlinks/default.nix | 17 ++++++--
 pkgs/top-level/all-packages.nix              |  2 +
 5 files changed, 58 insertions(+), 62 deletions(-)
 delete mode 100644 nixos/modules/system/etc/make-etc.sh

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index a8f0a59b6fa9..5482481b3ae3 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -8,17 +8,10 @@ let
 
   etc' = filter (f: f.enable) (attrValues config.environment.etc);
 
-  etc = pkgs.stdenv.mkDerivation {
+  etc = pkgs.makeSymlinks {
     name = "etc";
-
-    builder = ./make-etc.sh;
-
-    preferLocalBuild = true;
-
-    /* !!! Use toXML. */
-    sources = map (x: x.source) etc';
-    targets = map (x: x.target) etc';
-    modes = map (x: x.mode) etc';
+    path = "etc";
+    files = etc';
   };
 
 in
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
deleted file mode 100644
index 7cf68db9ddce..000000000000
--- a/nixos/modules/system/etc/make-etc.sh
+++ /dev/null
@@ -1,42 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/etc
-
-set -f
-sources_=($sources)
-targets_=($targets)
-modes_=($modes)
-set +f
-
-for ((i = 0; i < ${#targets_[@]}; i++)); do
-    source="${sources_[$i]}"
-    target="${targets_[$i]}"
-
-    if [[ "$source" =~ '*' ]]; then
-
-        # If the source name contains '*', perform globbing.
-        mkdir -p $out/etc/$target
-        for fn in $source; do
-            ln -s "$fn" $out/etc/$target/
-        done
-
-    else
-        
-        mkdir -p $out/etc/$(dirname $target)
-        if ! [ -e $out/etc/$target ]; then
-            ln -s $source $out/etc/$target
-        else
-            echo "duplicate entry $target -> $source"
-            if test "$(readlink $out/etc/$target)" != "$source"; then
-                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
-                exit 1
-            fi
-        fi
-        
-        if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}" > $out/etc/$target.mode
-        fi
-        
-    fi
-done
-
diff --git a/pkgs/build-support/make-symlinks/builder.sh b/pkgs/build-support/make-symlinks/builder.sh
index 70f1d2ca1b25..7039684db592 100644
--- a/pkgs/build-support/make-symlinks/builder.sh
+++ b/pkgs/build-support/make-symlinks/builder.sh
@@ -1,9 +1,43 @@
 source $stdenv/setup
 
-mkdir $out
-for file in $files
-do
-  subdir=`dirname $file`
-  mkdir -p $out/$subdir
-  ln -s $dir/$file $out/$file
+set -f
+sources_=($sources)
+targets_=($targets)
+modes_=($modes)
+path_=($path)
+set +f
+
+mkdir -p $out/$path_
+
+for ((i = 0; i < ${#targets_[@]}; i++)); do
+    source="${sources_[$i]}"
+    target="${targets_[$i]}"
+
+    if [[ "$source" =~ '*' ]]; then
+
+        # If the source name contains '*', perform globbing.
+        mkdir -p $out/$path_/$target
+        for fn in $source; do
+            ln -s "$fn" $out/$path_/$target/
+        done
+
+    else
+        
+        mkdir -p $out/$path_/$(dirname $target)
+        if ! [ -e $out/$path_/$target ]; then
+            ln -s $source $out/$path_/$target
+        else
+            echo "duplicate entry $target -> $source"
+            if test "$(readlink $out/$path_/$target)" != "$source"; then
+                echo "mismatched duplicate entry $(readlink $out/$path_/$target) <-> $source"
+                exit 1
+            fi
+        fi
+       
+        if test "${modes_[$i]}" != symlink; then
+            echo "${modes_[$i]}" > $out/$path_/$target.mode
+        fi
+        
+    fi
 done
+
diff --git a/pkgs/build-support/make-symlinks/default.nix b/pkgs/build-support/make-symlinks/default.nix
index 30584aceb9f8..68ca96c35592 100644
--- a/pkgs/build-support/make-symlinks/default.nix
+++ b/pkgs/build-support/make-symlinks/default.nix
@@ -1,7 +1,16 @@
-{name ? "", stdenv, dir, files}:
-
+{ pkgs, stdenv, name ? "", path ? "", files}:
+  with pkgs.lib;
 stdenv.mkDerivation {
-  inherit dir files;
-  name = if name == "" then dir.name else name;
+  inherit name;
+  inherit path;
+
   builder = ./builder.sh;
+
+  preferLocalBuild = true;
+
+  /* !!! Use toXML. */
+  sources = map (x: if isDerivation x then x else x.source) files;
+  targets = map (x: if isDerivation x then x.name else
+                      (if hasAttr "target" x then x.target else x.source.name)) files;
+  modes = map (x: if !isDerivation x && hasAttr "mode" x then x.mode else "symlink") files;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2592799d1b8..8472140ba7c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -364,6 +364,8 @@ let
       inherit stdenv kmod kernel nukeReferences rootModules allowMissing;
     };
 
+  makeSymlinks = args: (import ../build-support/make-symlinks) ({ inherit stdenv pkgs; } // args);
+
   pathsFromGraph = ../build-support/kernel/paths-from-graph.pl;
 
   srcOnly = args: (import ../build-support/src-only) ({inherit stdenv; } // args);
