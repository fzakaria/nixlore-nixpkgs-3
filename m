From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] make-initrd: fix for structuredAttrs
Date: Sun, 27 Oct 2019 10:49:13 +0000
Message-ID: <72074.patch.ea9ad7e38f26@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/ea9ad7e38f2635bee736d86df718b583106e9e0f
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no more "!!! should use XML" :)
---
 pkgs/build-support/kernel/make-initrd.nix | 23 ++++++-----------------
 pkgs/build-support/kernel/make-initrd.sh  | 22 ++++++----------------
 2 files changed, 12 insertions(+), 33 deletions(-)

diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
index ed5dbdaee171..152fe80aed66 100644
--- a/pkgs/build-support/kernel/make-initrd.nix
+++ b/pkgs/build-support/kernel/make-initrd.nix
@@ -12,7 +12,7 @@
 # `contents = {object = ...; symlink = /init;}' is a typical
 # argument.
 
-{ stdenvNoCC, perl, cpio, contents, ubootTools
+{ stdenvNoCC, closureInfo, cpio, contents, ubootTools, jq
 , name ? "initrd"
 , compressor ? "gzip -9n"
 , prepend ? []
@@ -26,27 +26,16 @@ let
 in stdenvNoCC.mkDerivation rec {
   inherit name;
 
-  builder = ./make-initrd.sh;
+  buildCommand = builtins.readFile ./make-initrd.sh;
 
   makeUInitrd = stdenvNoCC.hostPlatform.platform.kernelTarget == "uImage";
 
-  nativeBuildInputs = [ perl cpio ]
+  nativeBuildInputs = [ cpio jq ]
     ++ stdenvNoCC.lib.optional makeUInitrd ubootTools;
 
-  # !!! should use XML.
-  objects = map (x: x.object) contents;
-  symlinks = map (x: x.symlink) contents;
-  suffices = map (x: if x ? suffix then x.suffix else "none") contents;
-
-  # For obtaining the closure of `contents'.
-  # Note: we don't use closureInfo yet, as that won't build with nix-1.x.
-  # See #36268.
-  exportReferencesGraph =
-    lib.zipListsWith
-      (x: i: [("closure-${toValidStoreName (baseNameOf x.symlink)}-${toString i}") x.object])
-      contents
-      (lib.range 0 (lib.length contents - 1));
-  pathsFromGraph = ./paths-from-graph.pl;
+  inherit contents;
+
+  env.closure = "${closureInfo { rootPaths = map (x: x.object) contents; }}";
 
   inherit compressor prepend;
 }
diff --git a/pkgs/build-support/kernel/make-initrd.sh b/pkgs/build-support/kernel/make-initrd.sh
index 0aeaedeb3724..550aa39220c5 100644
--- a/pkgs/build-support/kernel/make-initrd.sh
+++ b/pkgs/build-support/kernel/make-initrd.sh
@@ -1,11 +1,5 @@
-source $stdenv/setup
-
 set -o pipefail
 
-objects=($objects)
-symlinks=($symlinks)
-suffices=($suffices)
-
 mkdir root
 
 # Needed for splash_helper, which gets run before init.
@@ -13,25 +7,21 @@ mkdir root/dev
 mkdir root/sys
 mkdir root/proc
 
+objectCount=$(<.attrs.json jq '.contents | length')
 
-for ((n = 0; n < ${#objects[*]}; n++)); do
-    object=${objects[$n]}
-    symlink=${symlinks[$n]}
-    suffix=${suffices[$n]}
+for ((n = 0; n < $objectCount; n++)); do
+    object=$(<.attrs.json jq -r ".contents[$n].object")
+    symlink=$(<.attrs.json jq -r ".contents[$n].symlink")
+    suffix=$(<.attrs.json jq -r '.contents['"$n"'] | if has("suffix") then .suffix else "" end')
     if test "$suffix" = none; then suffix=; fi
 
     mkdir -p $(dirname root/$symlink)
     ln -s $object$suffix root/$symlink
 done
 
-
-# Get the paths in the closure of `object'.
-storePaths=$(perl $pathsFromGraph closure-*)
-
-
 # Paths in cpio archives *must* be relative, otherwise the kernel
 # won't unpack 'em.
-(cd root && cp -prd --parents $storePaths .)
+(cd root && cp -prd --parents $(cat "$closure/store-paths") .)
 
 
 # Put the closure in a gzipped cpio archive.
