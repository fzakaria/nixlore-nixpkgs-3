From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fetchipfs: resume a failed download only while it grows
Date: Sun, 20 Dec 2026 00:16:13 +0000
Message-ID: <604865.patch.c4724da3229b@nixpkgs.nixlore.dev>
In-Reply-To: <604865@nixpkgs.nixlore.dev>
References: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865/commits/c4724da3229b22f17f88805d37a6951e672b8507
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both download loops repeated curl for as long as it exited 18 (partial
file), and the one for the given url started the download over each
time, so a server that kept cutting the transfer off made the build
loop forever. Resume after any failure but an HTTP error while the
file grows, the rule fetchurl follows.

Change-Id: Iaea6cbd0caf7ef61add8719bce51a76b46aaa544
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchipfs/builder.sh |  67 ++++++-----
 pkgs/build-support/fetchipfs/tests.nix  | 144 ++++++++++++++++++++++++
 pkgs/test/default.nix                   |   1 +
 3 files changed, 183 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/build-support/fetchipfs/tests.nix

diff --git a/pkgs/build-support/fetchipfs/builder.sh b/pkgs/build-support/fetchipfs/builder.sh
index f41eab6b7e30..277038b213f7 100644
--- a/pkgs/build-support/fetchipfs/builder.sh
+++ b/pkgs/build-support/fetchipfs/builder.sh
@@ -24,6 +24,26 @@ finish() {
     exit 0
 }
 
+# Download $2 to $1. Resume a failed download for as long as it grows; an
+# HTTP error (22, from --fail) does not go away by resuming.
+download() {
+    local target=$1 url=$2 size=0 newSize
+    while true; do
+        # keep this inside an if statement, since on failure it doesn't abort the script
+        if $curl -C - "$url" --output "$target"; then
+            return 0
+        elif [ $? -eq 22 ]; then
+            return 1
+        fi
+        newSize=0
+        if [ -e "$target" ]; then newSize=$(wc -c < "$target"); fi
+        if [ "$newSize" -le "$size" ]; then
+            return 1
+        fi
+        size=$newSize
+    done
+}
+
 ipfs_add() {
     if curl --retry 0 --head --silent "localhost:5001" > /dev/null; then
         echo "[0m[01;36m=IPFS=[0m add $ipfs"
@@ -43,40 +63,29 @@ mkdir download
 cd download
 
 if curl --retry 0 --head --silent "localhost:5001" > /dev/null; then
-    curlexit=18;
     echo "[0m[01;36m=IPFS=[0m get $ipfs"
-    # if we get error code 18, resume partial download
-    while [ $curlexit -eq 18 ]; do
-        # keep this inside an if statement, since on failure it doesn't abort the script
-        if $curl -C - "http://localhost:5001/api/v0/tar/cat?arg=$ipfs" --output "$ipfs.tar"; then
-            unpackFile "$ipfs.tar"
-            rm "$ipfs.tar"
-            set +o noglob
-            mv $(echo *) "$out"
-            finish
-        else
-            curlexit=$?;
-        fi
-    done
+    if download "$ipfs.tar" "http://localhost:5001/api/v0/tar/cat?arg=$ipfs"; then
+        unpackFile "$ipfs.tar"
+        rm "$ipfs.tar"
+        set +o noglob
+        mv $(echo *) "$out"
+        finish
+    fi
 fi
 
 if test -n "$url"; then
-    curlexit=18;
     echo "Downloading $url"
-    while [ $curlexit -eq 18 ]; do
-        # keep this inside an if statement, since on failure it doesn't abort the script
-        if $curl "$url" -O; then
-            set +o noglob
-            tmpfile=$(echo *)
-            unpackFile $tmpfile
-            rm $tmpfile
-            ipfs_add
-            mv $(echo *) "$out"
-            finish
-        else
-            curlexit=$?;
-        fi
-    done
+    # The name curl -O would pick, which unpackFile goes by.
+    tmpfile=${url%%[?#]*}
+    tmpfile=${tmpfile##*/}
+    if download "$tmpfile" "$url"; then
+        set +o noglob
+        unpackFile "$tmpfile"
+        rm "$tmpfile"
+        ipfs_add
+        mv $(echo *) "$out"
+        finish
+    fi
 fi
 
 echo "[01;31merror:[0m cannot download $ipfs from ipfs or the given url"
diff --git a/pkgs/build-support/fetchipfs/tests.nix b/pkgs/build-support/fetchipfs/tests.nix
new file mode 100644
index 000000000000..61f8137f8f8b
--- /dev/null
+++ b/pkgs/build-support/fetchipfs/tests.nix
@@ -0,0 +1,144 @@
+{
+  lib,
+  testers,
+  fetchipfs,
+  writeShellScriptBin,
+  runCommand,
+  ...
+}:
+let
+  # fetchipfs whose curl runs `answer` for each download, with the call
+  # number in `call` and the --output file in `target`. `daemon` decides
+  # whether the probe for a local IPFS daemon finds one.
+  fetchipfsWithMockCurl =
+    { daemon, answer }:
+    fetchipfs.override {
+      curl = writeShellScriptBin "curl" ''
+        set -eu -o pipefail
+        target=
+        prev=
+        for arg; do
+          case "$arg" in
+          --head)
+            ${if daemon then "exit 0" else "exit 7"}
+            ;;
+          esac
+          if [[ "$prev" == --output ]]; then
+            target=$arg
+          fi
+          prev=$arg
+        done
+        echo >> "$NIX_BUILD_TOP/curl-calls"
+        call=$(wc -l < "$NIX_BUILD_TOP/curl-calls")
+        echo "curl-mock: call $call: $*" >&2
+        ${answer}
+      '';
+    };
+
+  # Not fixed-output: the tests check the build, not a hash.
+  unfixed =
+    drv:
+    drv.overrideAttrs {
+      outputHash = null;
+      outputHashAlgo = null;
+      outputHashMode = null;
+    };
+
+  # A fetch whose curl runs `answer` and that must fail after `calls`
+  # download calls.
+  testGivesUp =
+    {
+      daemon,
+      url ? "",
+      answer ? "exit 18",
+      calls ? 1,
+    }:
+    testers.testBuildFailure' {
+      drv = unfixed (
+        (fetchipfsWithMockCurl {
+          inherit daemon;
+          answer = ''
+            # Stop a builder that would retry forever with an HTTP error,
+            # which it never resumes after.
+            if ((call > 10)); then
+              exit 22
+            fi
+            ${answer}
+          '';
+        })
+          {
+            ipfs = "QmTestFetchipfsGivesUp";
+            inherit url;
+            hash = lib.fakeHash;
+          }
+      );
+      expectedBuilderLogEntries = [
+        "curl-mock: call ${toString calls}:"
+        "cannot download"
+      ];
+      script = ''
+        if grep -q "curl-mock: call ${toString (calls + 1)}:" "$failed/testBuildFailure.log"; then
+          nixErrorLog "retried a download that made no progress"
+          exit 1
+        fi
+      '';
+    };
+
+  helloTar = runCommand "hello.tar" { } ''
+    echo hello > hello
+    tar --owner=0 --group=0 --mtime=@0 -cf "$out" hello
+  '';
+in
+{
+  # Tests that a download from the given url which moves no data is not
+  # resumed
+  url-gives-up = testGivesUp {
+    daemon = false;
+    url = "https://www.example.com/hello.tar";
+  };
+
+  # Tests that a download from the given url is resumed until it stops
+  # growing, and no further
+  url-stops-growing = testGivesUp {
+    daemon = false;
+    url = "https://www.example.com/hello.tar";
+    answer = ''
+      if ((call == 1)); then
+        printf data >> "$target"
+      fi
+      exit 18
+    '';
+    calls = 2;
+  };
+
+  # Tests that a download from a local IPFS daemon which moves no data is
+  # not resumed
+  daemon-gives-up = testGivesUp { daemon = true; };
+
+  # Tests that a cut-off download from the given url resumes, and is
+  # unpacked by the name in the url
+  url-resumes =
+    let
+      fetched = unfixed (
+        (fetchipfsWithMockCurl {
+          daemon = false;
+          answer = ''
+            if ((call == 1)); then
+              head -c 100 ${helloTar} >> "$target"
+              exit 18
+            fi
+            tail -c +101 ${helloTar} >> "$target"
+          '';
+        })
+          {
+            ipfs = "QmTestFetchipfsResumes";
+            url = "https://www.example.com/dir/hello.tar?query#fragment";
+            hash = lib.fakeHash;
+          }
+      );
+    in
+    runCommand "test-fetchipfs-url-resumes" { } ''
+      [[ "$(< ${fetched})" == hello ]]
+      touch "$out"
+    '';
+}
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index aa956b03fb2d..553678a70c49 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -140,6 +140,7 @@ in
   compress-drv = callPackage ../build-support/compress-drv/test.nix { };
 
   fetchurl = recurseIntoAttrs (callPackages ../build-support/fetchurl/tests.nix { });
+  fetchipfs = recurseIntoAttrs (callPackages ../build-support/fetchipfs/tests.nix { });
   fetchtorrent = recurseIntoAttrs (callPackages ../build-support/fetchtorrent/tests.nix { });
   fetchpatch = recurseIntoAttrs (callPackages ../build-support/fetchpatch/tests.nix { });
   fetchpatch2 = recurseIntoAttrs (
