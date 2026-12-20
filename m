From: =?utf-8?q?=C3=85smund_=C3=98stvold?= <aos@resoptima.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetchurl: do not count an earlier URL's data as progress
Date: Sun, 20 Dec 2026 00:16:15 +0000
Message-ID: <604865.patch.44bee19b7290@nixpkgs.nixlore.dev>
In-Reply-To: <604865@nixpkgs.nixlore.dev>
References: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865/commits/44bee19b7290dfe9b5cfdc9fff28bf98fd05ca64
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tryDownload measured growth from 0, but every URL writes to the same
target and nothing empties it in between. When one mirror left part
of the file and the next failed without sending anything, the next was
tried a second time, and the log said it "stopped at N bytes" though
it never sent a byte. Measure from what the target holds when the URL
is first tried.

Change-Id: I2b061a603dbfd0bab0e91baea850e06c067e1c13
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/build-support/fetchurl/builder.sh |  2 ++
 pkgs/build-support/fetchurl/tests.nix  | 28 +++++++++++++++++++++++---
 2 files changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index 6ef2baebd2ae..8c3503e464fe 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -61,6 +61,8 @@ tryDownload() {
     echo
     echo "trying $url"
     local size=0 newSize
+    # What an earlier URL left in the target is not progress of this one.
+    if [ -e "$target" ]; then size=$(wc -c < "$target"); fi
 
     success=
 
diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index 19037ae92827..e0186aad6224 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -85,13 +85,14 @@ let
       '';
     });
 
-  # A fetch whose curl runs `answer` and that must fail after `calls`
-  # calls, with each of `log` in the build log.
+  # A fetch from `urls` whose curl runs `answer` and that must fail after
+  # `calls` calls, with each of `log` in the build log.
   # Not fixed-output: testBuildFailure records the failure as the output.
   testGivesUp =
     {
       name,
       answer,
+      urls ? [ "https://www.example.com/source" ],
       calls ? 1,
       log ? [ ],
     }:
@@ -108,7 +109,7 @@ let
           '')
             {
               name = "test-fetchurl-${name}";
-              url = "https://www.example.com/source";
+              inherit urls;
               hash = emptyFile.outputHash;
               recursiveHash = true;
             }
@@ -396,6 +397,27 @@ in
     log = [ "error: download of https://www.example.com/source stopped at 4 bytes" ];
   };
 
+  # Tests that what an earlier url left behind does not count as progress
+  # of the next one
+  next-url-gives-up = testGivesUp {
+    name = "next-url-gives-up";
+    urls = [
+      "https://www.example.com/source"
+      "https://www.example.org/source"
+    ];
+    answer = ''
+      case "$call" in
+      # the first url sends some data, then nothing more
+      1) printf data >> "$out"; exit 18 ;;
+      2) exit 18 ;;
+      # the second url refuses the connection
+      *) exit 7 ;;
+      esac
+    '';
+    calls = 3;
+    log = [ "error: download of https://www.example.com/source stopped at 4 bytes" ];
+  };
+
   # Tests that an HTTP error is not resumed, even after some data
   http-error-gives-up = testGivesUp {
     name = "http-error-gives-up";
