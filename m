From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dockerTools: Eliminate layer creation copypasta
Date: Wed, 05 Dec 2018 20:04:31 +0000
Message-ID: <51587.patch.0a378ff01b8b@nixpkgs.nixlore.dev>
In-Reply-To: <51587@nixpkgs.nixlore.dev>
References: <51587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51587/commits/0a378ff01b8b5f7d36af1345c595594966f88d32
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract the layer creation code in to make-layer.sh and update
each layer creation function to use it.
---
 pkgs/build-support/docker/default.nix         | 62 +++++--------------
 pkgs/build-support/docker/make-layer.sh       | 44 +++++++++++++
 .../docker/store-path-to-layer.sh             | 24 -------
 3 files changed, 59 insertions(+), 71 deletions(-)
 create mode 100755 pkgs/build-support/docker/make-layer.sh
 delete mode 100755 pkgs/build-support/docker/store-path-to-layer.sh

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index f16cb7cec13a..865e911dfe75 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -157,7 +157,7 @@ rec {
         };
         inherit fromImage fromImageName fromImageTag;
 
-        buildInputs = [ utillinux e2fsprogs jshon rsync ];
+        buildInputs = [ utillinux e2fsprogs jshon rsync tarsum ];
       } ''
       rm -rf $out
 
@@ -292,18 +292,19 @@ rec {
         | jshon -d config \
         | jshon -s "1970-01-01T00:00:01Z" -i created > generic.json
 
+      mkdir layers
+      cd layers
       # WARNING!
       # The following code is fiddly w.r.t. ensuring every layer is
       # created, and that no paths are missed. If you change the
       # following head and tail call lines, double-check that your
       # code behaves properly when the number of layers equals:
       #      maxLayers-1, maxLayers, and maxLayers+1
-      head -n $((maxLayers - 1)) $paths | cat -n | xargs -P$NIX_BUILD_CORES -n2 ${./store-path-to-layer.sh}
+      head -n $((maxLayers - 1)) $paths | cat -n | xargs -P$NIX_BUILD_CORES -n2 ${./make-layer.sh} ../generic.json 0 0
       if [ $(cat $paths | wc -l) -ge $maxLayers ]; then
-        tail -n+$maxLayers $paths | xargs ${./store-path-to-layer.sh} $maxLayers
+        tail -n+$maxLayers $paths | xargs ${./make-layer.sh} ../generic.json 0 0 $maxLayers
       fi
-
-      echo "Finished building layer '$name'"
+      cd ..
 
       mv ./layers $out
     '';
@@ -324,21 +325,8 @@ rec {
     ''
       cp -r ${contents}/ ./layer
 
-      # Tar up the layer and throw it into 'layer.tar'.
-      echo "Packing layer..."
-      mkdir $out
-      tar -C layer --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=${toString uid} --group=${toString gid} -cf $out/layer.tar .
-
-      # Compute a checksum of the tarball.
-      echo "Computing layer checksum..."
-      tarhash=$(tarsum < $out/layer.tar)
-
-      # Add a 'checksum' field to the JSON, with the value set to the
-      # checksum of the tarball.
-      cat ${baseJson} | jshon -s "$tarhash" -i checksum > $out/json
-
-      # Indicate to docker that we're using schema version 1.0.
-      echo -n "1.0" > $out/VERSION
+      cd layer
+      ${./make-layer.sh} ${baseJson} ${toString uid} ${toString gid} "$out" .
     '';
 
   # Create a "layer" (set of files).
@@ -378,21 +366,8 @@ rec {
         (cd layer; eval "$extraCommands")
       fi
 
-      # Tar up the layer and throw it into 'layer.tar'.
-      echo "Packing layer..."
-      mkdir $out
-      tar -C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=${toString uid} --group=${toString gid} -cf $out/layer.tar .
-
-      # Compute a checksum of the tarball.
-      echo "Computing layer checksum..."
-      tarhash=$(tarsum < $out/layer.tar)
-
-      # Add a 'checksum' field to the JSON, with the value set to the
-      # checksum of the tarball.
-      cat ${baseJson} | jshon -s "$tarhash" -i checksum > $out/json
-
-      # Indicate to docker that we're using schema version 1.0.
-      echo -n "1.0" > $out/VERSION
+      cd layer
+      ${./make-layer.sh} ${baseJson} ${toString uid} ${toString gid} "$out" .
 
       echo "Finished building layer '${name}'"
     '';
@@ -465,18 +440,11 @@ rec {
       '';
 
       postUmount = ''
-        (cd layer; ${extraCommandsScript})
-
-        echo "Packing layer..."
-        mkdir $out
-        tar -C layer --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out/layer.tar .
-
-        # Compute the tar checksum and add it to the output json.
-        echo "Computing checksum..."
-        tarhash=$(${tarsum}/bin/tarsum < $out/layer.tar)
-        cat ${baseJson} | jshon -s "$tarhash" -i checksum > $out/json
-        # Indicate to docker that we're using schema version 1.0.
-        echo -n "1.0" > $out/VERSION
+        cd layer
+
+        (${extraCommandsScript})
+
+        ${./make-layer.sh} ${baseJson} - - "$out" .
 
         echo "Finished building layer '${name}'"
       '';
diff --git a/pkgs/build-support/docker/make-layer.sh b/pkgs/build-support/docker/make-layer.sh
new file mode 100755
index 000000000000..ff153cb40cfe
--- /dev/null
+++ b/pkgs/build-support/docker/make-layer.sh
@@ -0,0 +1,44 @@
+#!/bin/sh
+
+set -eu
+
+configJsonFile=$1
+shift
+uid=$1
+shift
+gid=$1
+shift
+outPath=$1
+shift
+
+tar_args=""
+if [ "$uid" != "-" ]; then
+    tar_args="$tar_args --owner=$uid"
+fi
+
+if [ "$gid" != "-" ]; then
+    tar_args="$tar_args --group=$gid"
+fi
+
+echo "Creating layer $outPath from $@"
+
+mkdir -p "$outPath"
+tar \
+    --append \
+    --preserve-permissions \
+    --hard-dereference \
+    --sort=name \
+    --mtime="@$SOURCE_DATE_EPOCH" \
+    $tar_args \
+    --file "$outPath/layer.tar" \
+    "$@"
+
+# Compute a checksum of the tarball.
+tarhash=$(tarsum < $outPath/layer.tar)
+
+# Add a 'checksum' field to the JSON, with the value set to the
+# checksum of the tarball.
+cat "$configJsonFile" | jshon -s "$tarhash" -i checksum > $outPath/json
+
+# Indicate to docker that we're using schema version 1.0.
+echo -n "1.0" > $outPath/VERSION
diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
deleted file mode 100755
index ff814c1f6130..000000000000
--- a/pkgs/build-support/docker/store-path-to-layer.sh
+++ /dev/null
@@ -1,24 +0,0 @@
-#!/bin/sh
-
-set -eu
-
-layerNumber=$1
-shift
-
-layerPath="./layers/$layerNumber"
-echo "Creating layer #$layerNumber for $@"
-
-mkdir -p "$layerPath"
-tar -rpf "$layerPath/layer.tar" --hard-dereference --sort=name \
-    --mtime="@$SOURCE_DATE_EPOCH" \
-    --owner=0 --group=0 "$@"
-
-# Compute a checksum of the tarball.
-tarhash=$(tarsum < $layerPath/layer.tar)
-
-# Add a 'checksum' field to the JSON, with the value set to the
-# checksum of the tarball.
-cat ./generic.json | jshon -s "$tarhash" -i checksum > $layerPath/json
-
-# Indicate to docker that we're using schema version 1.0.
-echo -n "1.0" > $layerPath/VERSION
