From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fetchurl: fail downloads that stall
Date: Sun, 20 Dec 2026 00:16:11 +0000
Message-ID: <604865.patch.03ba48867d1b@nixpkgs.nixlore.dev>
In-Reply-To: <604865@nixpkgs.nixlore.dev>
References: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865/commits/03ba48867d1b5292a7536b463877c351adc58b64
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curl has no time limit by default, so a server that stops sending data
holds the build forever. Give up after no data for
NIX_STALLED_DOWNLOAD_TIMEOUT seconds, 300 by default like Nix's
stalled-download-timeout; curl's --retry then tries again.

Change-Id: I929362faccc254f0c3a43a2635486ec45f664dd0
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchurl/builder.sh  |  4 +++
 pkgs/build-support/fetchurl/default.nix |  4 +++
 pkgs/build-support/fetchurl/tests.nix   | 42 +++++++++++++++++++++++++
 3 files changed, 50 insertions(+)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 9a5a8e2f7987..f42cb0d7c0dd 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -31,6 +31,10 @@ curl=(
     --disable-epsv
     --cookie-jar cookies
     --user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"
+    # Without a limit, curl waits forever on a server that stops sending.
+    # 300 s is the default of Nix's stalled-download-timeout.
+    --speed-limit 1
+    --speed-time "${NIX_STALLED_DOWNLOAD_TIMEOUT:-300}"
 )
 
 if ! [ -f "$SSL_CERT_FILE" ]; then
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 19aa80517f38..2a9dd7125016 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -124,6 +124,10 @@ let
       # This variable allows overriding the timeout for connecting to
       # the hashed mirrors.
       "NIX_CONNECT_TIMEOUT"
+
+      # This variable allows overriding how long a download may move no
+      # data before curl gives up on it.
+      "NIX_STALLED_DOWNLOAD_TIMEOUT"
     ]
     ++ (map (site: "NIX_MIRRORS_${site}") sites);
 
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index cd959a417153..1ce44c77116c 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -59,6 +59,31 @@ let
         }
         // args
       );
+  # fetchurl whose curl runs `answer` for each download, which goes to
+  # $out, with the call number in `call`. The hashed-mirror probe (--head)
+  # gets a 404.
+  fetchurlWithMockCurl =
+    answer:
+    fetchurl.override (previousArgs: {
+      curl = writeShellScriptBin "curl" ''
+        set -eu -o pipefail
+        for arg; do
+          case "$arg" in
+          -V|--version)
+            exec ${lib.getExe previousArgs.curl} "$arg"
+            ;;
+          --head)
+            printf 404
+            exit 22
+            ;;
+          esac
+        done
+        echo >> "$NIX_BUILD_TOP/curl-calls"
+        call=$(wc -l < "$NIX_BUILD_TOP/curl-calls")
+        echo "curl-mock: call $call: $*" >&2
+        ${answer}
+      '';
+    });
 in
 {
   # Tests that we can add curl flags via curlOpts (space separated)
@@ -271,4 +296,21 @@ in
     '';
   });
 
+  # Tests that a download which stops sending data fails instead of
+  # hanging the build
+  stall-limit =
+    testers.invalidateFetcherByDrvHash
+      (fetchurlWithMockCurl ''
+        if [[ " $* " != *" --speed-limit 1 --speed-time 300 "* ]]; then
+          echo "curl-mock: no stall limit" >&2
+          exit 1
+        fi
+        touch "$out"
+      '')
+      {
+        name = "test-fetchurl-stall-limit";
+        url = "https://www.example.com/source";
+        hash = emptyFile.outputHash;
+        recursiveHash = true;
+      };
 }
