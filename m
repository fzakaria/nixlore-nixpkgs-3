From: "Josef Grieb" <josef.grieb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] workmux: add passthru.tests
Date: Fri, 04 Dec 2026 13:06:02 +0000
Message-ID: <597493.patch.c5338dc411c5@nixpkgs.nixlore.dev>
In-Reply-To: <597493@nixpkgs.nixlore.dev>
References: <597493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597493/commits/c5338dc411c5ff6e0edcabaf3e771c86d2435822
X-GitHub-Login: 1Jo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204130602.KtFlBeqygnIfktyF9IMTVFYYbtO4ip5fRecMkNo6JgA@z>

Assisted-by: omp (anthropic/claude-opus-5-5)
---
 pkgs/by-name/wo/workmux/package.nix | 32 ++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
index 750b2ab2b557..3492d5ed79e9 100644
--- a/pkgs/by-name/wo/workmux/package.nix
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -9,6 +9,7 @@
   versionCheckHook,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  runCommand,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -60,7 +61,36 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # writableTmpDirAsHomeHook) through versionCheckHook's env-stripping subshell.
   versionCheckKeepEnvironment = [ "HOME" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.worktree-lifecycle =
+      runCommand "workmux-test-worktree-lifecycle"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            gitMinimal
+            # workmux writes a log file under $HOME on startup.
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          git init -q -b main repo
+          cd repo
+          git -c user.name=nix -c user.email=nix@localhost commit -q --allow-empty -m init
+
+          workmux add --headless feature
+          wt=$(workmux path feature)
+          test -d "$wt"
+          git -C "$wt" rev-parse --abbrev-ref HEAD | grep -qx feature
+          git worktree list --porcelain | grep -qx 'branch refs/heads/feature'
+
+          workmux remove -f feature
+          test ! -e "$wt"
+          if git rev-parse --verify -q refs/heads/feature; then exit 1; fi
+
+          touch $out
+        '';
+  };
 
   meta = {
     description = "Git worktrees + tmux windows for zero-friction parallel dev";
