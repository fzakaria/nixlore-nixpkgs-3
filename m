From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fetchurl: resume a failed download only while it grows
Date: Sun, 20 Dec 2026 00:16:12 +0000
Message-ID: <604865.patch.dd2de4c31d12@nixpkgs.nixlore.dev>
In-Reply-To: <604865@nixpkgs.nixlore.dev>
References: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865/commits/dd2de4c31d121449057cedfe586f30ade6fbffec
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tryDownload resumed for as long as curl exited 18 (partial file), so a
server that kept cutting the transfer off without sending more data
made the build loop forever, while a transfer that failed any other
way, such as a stall, was never resumed. Resume after any failure but
an HTTP error while the file grows, then try the next URL.

Change-Id: Ia8cbc35acc4e949cc6b5428636a5c699f092fab9
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchurl/builder.sh | 20 ++++--
 pkgs/build-support/fetchurl/tests.nix  | 91 ++++++++++++++++++++++++++
 2 files changed, 106 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index f42cb0d7c0dd..6ef2baebd2ae 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -60,19 +60,29 @@ tryDownload() {
     local target="$2"
     echo
     echo "trying $url"
-    local curlexit=18;
+    local size=0 newSize
 
     success=
 
-    # if we get error code 18, resume partial download
-    while [ "$curlexit" -eq 18 ]; do
+    # resume a failed download for as long as it grows; an HTTP error (22,
+    # from --fail) does not go away by resuming
+    while true; do
        # keep this inside an if statement, since on failure it doesn't abort the script
        if "${curl[@]}" -C - --fail "$url" --output "$target" 2> >(tr '\r' '\n'); then
           success=1
           break
-       else
-          curlexit=$?;
+       elif [ $? -eq 22 ]; then
+          break
+       fi
+       newSize=0
+       if [ -e "$target" ]; then newSize=$(wc -c < "$target"); fi
+       if [ "$newSize" -le "$size" ]; then
+          if [ "$newSize" -gt 0 ]; then
+             echo "error: download of $url stopped at $newSize bytes"
+          fi
+          break
        fi
+       size=$newSize
     done
 }
 
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index 1ce44c77116c..19037ae92827 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -84,6 +84,52 @@ let
         ${answer}
       '';
     });
+
+  # A fetch whose curl runs `answer` and that must fail after `calls`
+  # calls, with each of `log` in the build log.
+  # Not fixed-output: testBuildFailure records the failure as the output.
+  testGivesUp =
+    {
+      name,
+      answer,
+      calls ? 1,
+      log ? [ ],
+    }:
+    testers.testBuildFailure' {
+      drv =
+        (
+          (fetchurlWithMockCurl ''
+            # Stop a builder that would retry forever with an HTTP error,
+            # which it never resumes after.
+            if ((call > 10)); then
+              exit 22
+            fi
+            ${answer}
+          '')
+            {
+              name = "test-fetchurl-${name}";
+              url = "https://www.example.com/source";
+              hash = emptyFile.outputHash;
+              recursiveHash = true;
+            }
+        ).overrideAttrs
+          {
+            outputHash = null;
+            outputHashAlgo = null;
+            outputHashMode = null;
+          };
+      expectedBuilderLogEntries = [
+        "curl-mock: call ${toString calls}:"
+        "error: cannot download"
+      ]
+      ++ log;
+      script = ''
+        if grep -q "curl-mock: call ${toString (calls + 1)}:" "$failed/testBuildFailure.log"; then
+          nixErrorLog "retried a download that cannot succeed"
+          exit 1
+        fi
+      '';
+    };
 in
 {
   # Tests that we can add curl flags via curlOpts (space separated)
@@ -313,4 +359,49 @@ in
         hash = emptyFile.outputHash;
         recursiveHash = true;
       };
+
+  # Tests that a failed download resumes while it makes progress, whether
+  # the transfer was cut off (18) or stalled (28)
+  partial-download-resumes =
+    testers.invalidateFetcherByDrvHash
+      (fetchurlWithMockCurl ''
+        printf 'part%s\n' "$call" >> "$out"
+        case "$call" in
+        1) exit 18 ;;
+        2) exit 28 ;;
+        esac
+      '')
+      {
+        name = "test-fetchurl-partial-download-resumes";
+        url = "https://www.example.com/source";
+        sha256 = builtins.hashString "sha256" "part1\npart2\npart3\n";
+      };
+
+  # Tests that a download which moves no data is not resumed
+  partial-download-gives-up = testGivesUp {
+    name = "partial-download-gives-up";
+    answer = "exit 18";
+  };
+
+  # Tests that a download is resumed until it stops growing, and no further
+  partial-download-stops-growing = testGivesUp {
+    name = "partial-download-stops-growing";
+    answer = ''
+      if ((call == 1)); then
+        printf data >> "$out"
+      fi
+      exit 18
+    '';
+    calls = 2;
+    log = [ "error: download of https://www.example.com/source stopped at 4 bytes" ];
+  };
+
+  # Tests that an HTTP error is not resumed, even after some data
+  http-error-gives-up = testGivesUp {
+    name = "http-error-gives-up";
+    answer = ''
+      printf x >> "$out"
+      exit 22
+    '';
+  };
 }
