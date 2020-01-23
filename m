From: "Raitis Veinbahs" <veinbahs+nixpkgs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-gitignore: update to v3.0.2 (mostly compatible changes)
Date: Thu, 23 Jan 2020 15:41:16 +0000
Message-ID: <78371.patch.e54c5b6e1e84@nixpkgs.nixlore.dev>
In-Reply-To: <78371@nixpkgs.nixlore.dev>
References: <78371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78371/commits/e54c5b6e1e8425e11d6e693808217c188dfe3810
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nix-gitignore/default.nix | 21 ++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index 28ee6bad5540..0fda0ce92da1 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -147,22 +147,27 @@ in rec {
         ' sh {} \; > $out
       '');
 
-  withGitignoreFile = patterns: root:
-    lib.toList patterns ++ [(root + "/.gitignore")];
+  withGitIgnoredFilesAndDirs = patterns: root:
+    lib.toList patterns ++ [(root + "/.gitignore") (".git")];
 
-  withRecursiveGitignoreFile = patterns: root:
+  withRecursiveGitIgnoredFilesAndDirs = patterns: root:
     lib.toList patterns ++ [(compileRecursiveGitignore root)];
 
   # filterSource derivatives
+  gitignoreFilterSourcePureNamed = name: filter: patterns: root:
+    builtins.path {
+      inherit name;
+      path = root;
+      filter = gitignoreFilterPure filter patterns root;
+    };
 
-  gitignoreFilterSourcePure = filter: patterns: root:
-    filterSource (gitignoreFilterPure filter patterns root) root;
+  gitignoreFilterSourcePure = gitignoreFilterSourcePureNamed "gitignore-src";
 
   gitignoreFilterSource = filter: patterns: root:
-    gitignoreFilterSourcePure filter (withGitignoreFile patterns root) root;
+    gitignoreFilterSourcePure filter (withGitIgnoredFilesAndDirs patterns root) root;
 
   gitignoreFilterRecursiveSource = filter: patterns: root:
-    gitignoreFilterSourcePure filter (withRecursiveGitignoreFile patterns root) root;
+    gitignoreFilterSourcePure filter (withRecursiveGitIgnoredFilesAndDirs patterns root) root;
 
   # "Filter"-less alternatives
 
@@ -174,5 +179,5 @@ in rec {
       "use [] or \"\" if there are no additional patterns"
     else gitignoreFilterSource (_: _: true) patterns;
 
-  gitignoreRecursiveSource = gitignoreFilterSourcePure (_: _: true);
+  gitignoreRecursiveSource = gitignoreFilterRecursiveSource (_: _: true);
 }
