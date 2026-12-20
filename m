From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fetchipfs: remove the daemon's partial download before trying the url
Date: Sun, 20 Dec 2026 00:16:14 +0000
Message-ID: <604865.patch.c75e39b6994a@nixpkgs.nixlore.dev>
In-Reply-To: <604865@nixpkgs.nixlore.dev>
References: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865/commits/c75e39b6994a7b28d9efae4ed31d1e9b80e148a7
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the download from a local IPFS daemon failed, what it had written
stayed in the download directory. The url path moves everything in
that directory to $out, so a download from the url that succeeded
still failed the build with "mv: target ... No such file or
directory". Since the parent commit the daemon path also gives up on a
transfer that stops growing, so this fallback is reached more often.

Change-Id: I351da285327ac4f6d9a47a2bee73bae1f160fcf4
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchipfs/builder.sh |  2 ++
 pkgs/build-support/fetchipfs/tests.nix  | 40 +++++++++++++++++++++++--
 2 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchipfs/builder.sh b/pkgs/build-support/fetchipfs/builder.sh
index 277038b213f7..138cfebc51d0 100644
--- a/pkgs/build-support/fetchipfs/builder.sh
+++ b/pkgs/build-support/fetchipfs/builder.sh
@@ -71,6 +71,8 @@ if curl --retry 0 --head --silent "localhost:5001" > /dev/null; then
         mv $(echo *) "$out"
         finish
     fi
+    # What the daemon sent would end up in the output of the url download.
+    rm -f "$ipfs.tar"
 fi
 
 if test -n "$url"; then
diff --git a/pkgs/build-support/fetchipfs/tests.nix b/pkgs/build-support/fetchipfs/tests.nix
index 61f8137f8f8b..5c80880ed639 100644
--- a/pkgs/build-support/fetchipfs/tests.nix
+++ b/pkgs/build-support/fetchipfs/tests.nix
@@ -9,9 +9,14 @@
 let
   # fetchipfs whose curl runs `answer` for each download, with the call
   # number in `call` and the --output file in `target`. `daemon` decides
-  # whether the probe for a local IPFS daemon finds one.
+  # whether the probe for a local IPFS daemon finds one, and `daemonStops`
+  # whether it is gone after the first download call.
   fetchipfsWithMockCurl =
-    { daemon, answer }:
+    {
+      daemon,
+      daemonStops ? false,
+      answer,
+    }:
     fetchipfs.override {
       curl = writeShellScriptBin "curl" ''
         set -eu -o pipefail
@@ -20,6 +25,7 @@ let
         for arg; do
           case "$arg" in
           --head)
+            ${lib.optionalString daemonStops ''[[ -e "$NIX_BUILD_TOP/curl-calls" ]] && exit 7''}
             ${if daemon then "exit 0" else "exit 7"}
             ;;
           esac
@@ -141,4 +147,34 @@ in
       [[ "$(< ${fetched})" == hello ]]
       touch "$out"
     '';
+
+  # Tests that a download from a local IPFS daemon which is cut off falls
+  # back to the given url, and leaves nothing behind in the output
+  daemon-falls-back-to-url =
+    let
+      fetched = unfixed (
+        (fetchipfsWithMockCurl {
+          daemon = true;
+          daemonStops = true;
+          answer = ''
+            case "$call" in
+            # the daemon sends part of the tar, then nothing more
+            1) head -c 100 ${helloTar} >> "$target"; exit 18 ;;
+            2) exit 18 ;;
+            # the url sends all of it
+            *) cat ${helloTar} >> "$target" ;;
+            esac
+          '';
+        })
+          {
+            ipfs = "QmTestFetchipfsFallsBack";
+            url = "https://www.example.com/hello.tar";
+            hash = lib.fakeHash;
+          }
+      );
+    in
+    runCommand "test-fetchipfs-daemon-falls-back-to-url" { } ''
+      [[ "$(< ${fetched})" == hello ]]
+      touch "$out"
+    '';
 }
