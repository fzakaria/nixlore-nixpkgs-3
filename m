From: "knupfer" <fknupfer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] initial draft
Date: Sun, 04 Sep 2016 18:45:08 +0000
Message-ID: <18296.patch.4f7fae22c257@nixpkgs.nixlore.dev>
In-Reply-To: <18296@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296/commits/4f7fae22c25758f576eeea46d5939b34a9c43133
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/default.nix | 10 ++-
 pkgs/build-support/fetchipfs/builder.sh  | 93 ++++++++++++++++++++++++
 pkgs/build-support/fetchipfs/default.nix | 54 ++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 +
 4 files changed, 157 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/build-support/fetchipfs/builder.sh
 create mode 100644 pkgs/build-support/fetchipfs/default.nix

diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
index bf63df4d154e..fe8511a237eb 100644
--- a/pkgs/applications/misc/hello/default.nix
+++ b/pkgs/applications/misc/hello/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchipfs }:
 
 stdenv.mkDerivation rec {
   name = "hello-2.10";
 
-  src = fetchurl {
-    url = "mirror://gnu/hello/${name}.tar.gz";
-    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
+  src = fetchipfs {
+    url    = "https://ftp.gnu.org/gnu/hello/hello-2.10.tar.gz";
+    ipfs   = "QmeWBgpeMSNV9Mvp85N7jyFxbhUpgySANJsef5XQYyykjd";
+    sha256 = "0lbgr8d2vhblhczc16llcrvid6v7s678733zac6jbm6gy2di1mjb";
+    execs  = [ "configure" ];
   };
 
   doCheck = false;
diff --git a/pkgs/build-support/fetchipfs/builder.sh b/pkgs/build-support/fetchipfs/builder.sh
new file mode 100644
index 000000000000..cdc698cf9025
--- /dev/null
+++ b/pkgs/build-support/fetchipfs/builder.sh
@@ -0,0 +1,93 @@
+source $stdenv/setup
+
+# Curl flags to handle redirects, not use EPSV, handle cookies for
+# servers to need them during redirects, and work on SSL without a
+# certificate (this isn't a security problem because we check the
+# cryptographic hash of the output anyway).
+
+set -o noglob
+
+curl="curl            \
+ --location           \
+ --max-redirs 20      \
+ --retry 2            \
+ --disable-epsv       \
+ --cookie-jar cookies \
+ --insecure           \
+ --speed-time 5       \
+ -#                   \
+ --fail               \
+ $curlOpts            \
+ $NIX_CURL_FLAGS"
+
+finish() {
+    find "$out" -type f -exec chmod 644 {} \;
+    for exes in $execs; do
+        chmod +x "$out/$exes"
+    done
+    runHook postFetch
+    set +o noglob
+    exit 0
+}
+
+echo
+echo -n "[0m[01;36m=IPFS=[0m get"
+
+if test -d "/ipfs/$ipfs"; then
+    echo " /ipfs/$ipfs"
+    (timeout 5 cp -r "/ipfs/$ipfs" "$out" && finish)
+    echo "Timed out"
+fi
+
+if $curl --retry 0 --head --silent "localhost:$port/ipfs/$ipfs" > /dev/null; then
+    curlexit=18;
+    echo " localhost:$port/ipfs/$ipfs"
+    # if we get error code 18, resume partial download
+    while [ $curlexit -eq 18 ]; do
+        # keep this inside an if statement, since on failure it doesn't abort the script
+        if $curl -C - --fail "http://localhost:$port/api/v0/get?arg=$ipfs&archive=true" --output "$ipfs.tar"; then
+            unpackFile "$ipfs.tar"
+            mv "$ipfs" "$out"
+            finish
+        else
+            curlexit=$?;
+        fi
+    done
+fi
+
+if test -n "$url"; then
+    curlexit=18;
+    echo " $url"
+    mkdir download
+    cd download
+    while [ $curlexit -eq 18 ]; do
+        # keep this inside an if statement, since on failure it doesn't abort the script
+        if $curl "$url" -O; then
+            tmpfile=$(echo *)
+            unpackFile $tmpfile
+            rm $tmpfile
+            mv $(echo *) "$out"
+            finish
+        else
+            curlexit=$?;
+        fi
+    done
+fi
+
+curlexit=18;
+echo " https://ipfs.io/ipfs/$ipfs"
+while [ $curlexit -eq 18 ]; do
+    # keep this inside an if statement, since on failure it doesn't abort the script
+    if $curl "https://ipfs.io/api/v0/get?arg=$ipfs&archive=true&compress=true" --output "$ipfs.tar.gz"; then
+        unpackFile "$ipfs.tar.gz"
+        mv "$ipfs" "$out"
+        finish
+    else
+        curlexit=$?;
+    fi
+done
+
+echo "[01;31merror:[0m cannot download $ipfs from ipfs or the given url"
+echo
+set +o noglob
+exit 1
diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
new file mode 100644
index 000000000000..b1803a4d35e6
--- /dev/null
+++ b/pkgs/build-support/fetchipfs/default.nix
@@ -0,0 +1,54 @@
+{ stdenv
+, curl
+}:
+
+{ ipfs
+, url            ? ""
+, curlOpts       ? ""
+, outputHash     ? ""
+, outputHashAlgo ? ""
+, md5            ? ""
+, sha1           ? ""
+, sha256         ? ""
+, sha512         ? ""
+, meta           ? {}
+, port           ? "8080"
+, postFetch      ? ""
+, execs          ? []
+}:
+
+assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
+
+let
+
+  hasHash = (outputHash != "" && outputHashAlgo != "")
+    || md5 != "" || sha1 != "" || sha256 != "" || sha512 != "";
+
+in
+
+if (!hasHash) then throw "Specify sha for fetchipfs fixed-output derivation" else stdenv.mkDerivation {
+  name = "ipfs_"+ipfs;
+  builder = ./builder.sh;
+  buildInputs = [ curl ];
+
+  # New-style output content requirements.
+  outputHashAlgo = if outputHashAlgo != "" then outputHashAlgo else
+      if sha512 != "" then "sha512" else if sha256 != "" then "sha256" else if sha1 != "" then "sha1" else "md5";
+  outputHash = if outputHash != "" then outputHash else
+      if sha512 != "" then sha512 else if sha256 != "" then sha256 else if sha1 != "" then sha1 else md5;
+
+  outputHashMode = "recursive";
+
+  inherit curlOpts
+          postFetch
+          ipfs
+          execs
+          url
+          port;
+
+  # Doing the download on a remote machine just duplicates network
+  # traffic, so don't do that.
+  preferLocalBuild = true;
+
+  inherit meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db74c386e39d..f1403d8a421a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -197,6 +197,10 @@ in
     inherit curl stdenv;
   };
 
+  fetchipfs = import ../build-support/fetchipfs {
+    inherit curl stdenv;
+  };
+
   # fetchurlBoot is used for curl and its dependencies in order to
   # prevent a cyclic dependency (curl depends on curl.tar.bz2,
   # curl.tar.bz2 depends on fetchurl, fetchurl depends on curl).  It
