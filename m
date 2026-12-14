From: "Peter Kolloch" <kolloch@eigenvalue.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: deduplicate completeDeps without lib.unique
Date: Mon, 14 Dec 2026 22:38:11 +0000
Message-ID: <602526.patch.9a532891c6a9@nixpkgs.nixlore.dev>
In-Reply-To: <602526@nixpkgs.nixlore.dev>
References: <602526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602526/commits/9a532891c6a9a7932da5ea7f727289ed77cc4f2b
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Claude-Session: https://claude.ai/code/session_0133xrijxybQVKVW7SbhodWu
---
 .../rust/build-rust-crate/default.nix         | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 574af45c0575..e18527506086 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -130,6 +130,23 @@ let
   # instability unnecessarily.
   needUnstableCLI = dependencies: lib.any (dep: dep.stdlib or false) dependencies;
 
+  # `lib.unique` for lists of derivations, in O(n log n) instead of O(n^2)
+  # time. `genericClosure` without successors (`operator = _: [ ]`) only
+  # removes elements with a duplicate `key`, keeping the first of each in
+  # order. Keyed by `outPath`, it keeps the same elements as `lib.unique`,
+  # whose `==` compares derivations by their `outPath`.
+  uniqueDrvs =
+    drvs:
+    map (e: e.drv) (
+      builtins.genericClosure {
+        startSet = map (drv: {
+          key = drv.outPath;
+          inherit drv;
+        }) drvs;
+        operator = _: [ ];
+      }
+    );
+
   inherit (import ./log.nix { inherit lib; }) noisily echo_colored;
 
   configureCrate = import ./configure-crate.nix {
@@ -481,8 +498,8 @@ lib.makeOverridable
         dependencies = map lib.getLib (dependencies_ ++ lib.optionals buildTests_ devDependencies_);
         buildDependencies = map lib.getLib buildDependencies_;
 
-        completeDeps = lib.unique (dependencies ++ lib.concatMap (dep: dep.completeDeps) dependencies);
-        completeBuildDeps = lib.unique (
+        completeDeps = uniqueDrvs (dependencies ++ lib.concatMap (dep: dep.completeDeps) dependencies);
+        completeBuildDeps = uniqueDrvs (
           buildDependencies
           ++ lib.concatMap (dep: dep.completeBuildDeps ++ dep.completeDeps) buildDependencies
         );
