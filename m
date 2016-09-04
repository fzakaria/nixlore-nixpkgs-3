From: "knupfer" <fknupfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use `ipfs tar add`
Date: Sun, 04 Sep 2016 18:45:09 +0000
Message-ID: <18296.patch.63dbd0fb03ff@nixpkgs.nixlore.dev>
In-Reply-To: <18296@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296/commits/63dbd0fb03ff6a8b01fb53ab032c1b868bb1d49e
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix |  5 +--
 pkgs/build-support/fetchipfs/builder.sh  | 54 +++++++++++-------------
 pkgs/build-support/fetchipfs/default.nix |  4 +-
 3 files changed, 27 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index fe8511a237eb..92c95392b9de 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -5,9 +5,8 @@ stdenv.mkDerivation rec {
 
   src = fetchipfs {
     url    = "https://ftp.gnu.org/gnu/hello/hello-2.10.tar.gz";
-    ipfs   = "QmeWBgpeMSNV9Mvp85N7jyFxbhUpgySANJsef5XQYyykjd";
-    sha256 = "0lbgr8d2vhblhczc16llcrvid6v7s678733zac6jbm6gy2di1mjb";
-    execs  = [ "configure" ];
+    ipfs   = "QmWyj65ak3wd8kG2EvPCXKd6Tij15m4SwJz6g2yG2rQ7w8";
+    sha256 = "1im1gglfm4k10bh4mdaqzmx3lm3kivnsmxrvl6vyvmfqqzljq75l";
   };
 
   doCheck = false;
diff --git a/pkgs/build-support/fetchipfs/builder.sh b/pkgs/build-support/fetchipfs/builder.sh
index cdc698cf9025..7a6a517566f5 100644
--- a/pkgs/build-support/fetchipfs/builder.sh
+++ b/pkgs/build-support/fetchipfs/builder.sh
@@ -21,33 +21,40 @@ curl="curl            \
  $NIX_CURL_FLAGS"
 
 finish() {
-    find "$out" -type f -exec chmod 644 {} \;
-    for exes in $execs; do
-        chmod +x "$out/$exes"
-    done
     runHook postFetch
     set +o noglob
     exit 0
 }
 
+ipfs_add() {
+    if curl --retry 0 --head --silent "localhost:5001" > /dev/null; then
+        echo "[0m[01;36m=IPFS=[0m add $ipfs"
+        tar --owner=root --group=root -cWf "source.tar" $(echo *)
+        res=$(curl -# -F "file=@source.tar" "localhost:5001/api/v0/tar/add" | sed 's/.*"Hash":"\(.*\)".*/\1/')
+        if [ $ipfs != $res ]; then
+            echo "\`ipfs tar add' results in $res when $ipfs is expected"
+            exit 1
+        fi
+        rm "source.tar"
+    fi
+}
+
 echo
-echo -n "[0m[01;36m=IPFS=[0m get"
 
-if test -d "/ipfs/$ipfs"; then
-    echo " /ipfs/$ipfs"
-    (timeout 5 cp -r "/ipfs/$ipfs" "$out" && finish)
-    echo "Timed out"
-fi
+mkdir download
+cd download
 
-if $curl --retry 0 --head --silent "localhost:$port/ipfs/$ipfs" > /dev/null; then
+if curl --retry 0 --head --silent "localhost:5001" > /dev/null; then
     curlexit=18;
-    echo " localhost:$port/ipfs/$ipfs"
+    echo "[0m[01;36m=IPFS=[0m get $ipfs"
     # if we get error code 18, resume partial download
     while [ $curlexit -eq 18 ]; do
         # keep this inside an if statement, since on failure it doesn't abort the script
-        if $curl -C - --fail "http://localhost:$port/api/v0/get?arg=$ipfs&archive=true" --output "$ipfs.tar"; then
+        if $curl -C - "http://localhost:5001/api/v0/tar/cat?arg=$ipfs" --output "$ipfs.tar"; then
             unpackFile "$ipfs.tar"
-            mv "$ipfs" "$out"
+            rm "$ipfs.tar"
+            set +o noglob
+            mv $(echo *) "$out"
             finish
         else
             curlexit=$?;
@@ -57,15 +64,15 @@ fi
 
 if test -n "$url"; then
     curlexit=18;
-    echo " $url"
-    mkdir download
-    cd download
+    echo "Downloading $url"
     while [ $curlexit -eq 18 ]; do
         # keep this inside an if statement, since on failure it doesn't abort the script
         if $curl "$url" -O; then
+            set +o noglob
             tmpfile=$(echo *)
             unpackFile $tmpfile
             rm $tmpfile
+            ipfs_add
             mv $(echo *) "$out"
             finish
         else
@@ -74,19 +81,6 @@ if test -n "$url"; then
     done
 fi
 
-curlexit=18;
-echo " https://ipfs.io/ipfs/$ipfs"
-while [ $curlexit -eq 18 ]; do
-    # keep this inside an if statement, since on failure it doesn't abort the script
-    if $curl "https://ipfs.io/api/v0/get?arg=$ipfs&archive=true&compress=true" --output "$ipfs.tar.gz"; then
-        unpackFile "$ipfs.tar.gz"
-        mv "$ipfs" "$out"
-        finish
-    else
-        curlexit=$?;
-    fi
-done
-
 echo "[01;31merror:[0m cannot download $ipfs from ipfs or the given url"
 echo
 set +o noglob
diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
index b1803a4d35e6..196b3bebc916 100644
--- a/pkgs/build-support/fetchipfs/default.nix
+++ b/pkgs/build-support/fetchipfs/default.nix
@@ -14,7 +14,6 @@
 , meta           ? {}
 , port           ? "8080"
 , postFetch      ? ""
-, execs          ? []
 }:
 
 assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
@@ -27,7 +26,7 @@ let
 in
 
 if (!hasHash) then throw "Specify sha for fetchipfs fixed-output derivation" else stdenv.mkDerivation {
-  name = "ipfs_"+ipfs;
+  name = ipfs;
   builder = ./builder.sh;
   buildInputs = [ curl ];
 
@@ -42,7 +41,6 @@ if (!hasHash) then throw "Specify sha for fetchipfs fixed-output derivation" els
   inherit curlOpts
           postFetch
           ipfs
-          execs
           url
           port;
 
