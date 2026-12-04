From: "Josef Grieb" <josef.grieb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] workmux: add nixosTests.workmux to passthru.tests
Date: Fri, 04 Dec 2026 13:06:04 +0000
Message-ID: <597493.patch.f75ac4aec55e@nixpkgs.nixlore.dev>
In-Reply-To: <597493@nixpkgs.nixlore.dev>
References: <597493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597493/commits/f75ac4aec55eb13ca66096318544c631b22c4d1d
X-GitHub-Login: 1Jo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130604.gwl7LIRrR_Q9QDYByDJ9-OoRyDKBtoIhReGAS2MYwwk@z>

Assisted-by: omp (anthropic/claude-opus-5-5)
---
 pkgs/by-name/wo/workmux/package.nix | 52 ++++++++++++++++-------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
index 3492d5ed79e9..6230c7f6f50e 100644
--- a/pkgs/by-name/wo/workmux/package.nix
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -9,6 +9,7 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  nixosTests,
   runCommand,
 }:
 
@@ -63,33 +64,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests.worktree-lifecycle =
-      runCommand "workmux-test-worktree-lifecycle"
-        {
-          nativeBuildInputs = [
-            finalAttrs.finalPackage
-            gitMinimal
-            # workmux writes a log file under $HOME on startup.
-            writableTmpDirAsHomeHook
-          ];
-        }
-        ''
-          git init -q -b main repo
-          cd repo
-          git -c user.name=nix -c user.email=nix@localhost commit -q --allow-empty -m init
+    tests = {
+      inherit (nixosTests) workmux;
+      worktree-lifecycle =
+        runCommand "workmux-test-worktree-lifecycle"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+              gitMinimal
+              # workmux writes a log file under $HOME on startup.
+              writableTmpDirAsHomeHook
+            ];
+          }
+          ''
+            git init -q -b main repo
+            cd repo
+            git -c user.name=nix -c user.email=nix@localhost commit -q --allow-empty -m init
 
-          workmux add --headless feature
-          wt=$(workmux path feature)
-          test -d "$wt"
-          git -C "$wt" rev-parse --abbrev-ref HEAD | grep -qx feature
-          git worktree list --porcelain | grep -qx 'branch refs/heads/feature'
+            workmux add --headless feature
+            wt=$(workmux path feature)
+            test -d "$wt"
+            git -C "$wt" rev-parse --abbrev-ref HEAD | grep -qx feature
+            git worktree list --porcelain | grep -qx 'branch refs/heads/feature'
 
-          workmux remove -f feature
-          test ! -e "$wt"
-          if git rev-parse --verify -q refs/heads/feature; then exit 1; fi
+            workmux remove -f feature
+            test ! -e "$wt"
+            if git rev-parse --verify -q refs/heads/feature; then exit 1; fi
 
-          touch $out
-        '';
+            touch $out
+          '';
+    };
   };
 
   meta = {
