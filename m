From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgitlocal: fix permission problem
Date: Wed, 22 Nov 2017 14:50:40 +0000
Message-ID: <31937.patch.4d3fc8e0e9d9@nixpkgs.nixlore.dev>
In-Reply-To: <31937@nixpkgs.nixlore.dev>
References: <31937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31937/commits/4d3fc8e0e9d9f218639ef0fd23f0aa218d1fe9a2
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not possible to change the git index within the /nix/store/ so we
copy the git folder in /tmp and operates on it via GTI_DIR.
---
 pkgs/build-support/fetchgitlocal/default.nix | 37 +++++++++++---------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/build-support/fetchgitlocal/default.nix b/pkgs/build-support/fetchgitlocal/default.nix
index 7a25966e9fb5..cc58bdecad6b 100644
--- a/pkgs/build-support/fetchgitlocal/default.nix
+++ b/pkgs/build-support/fetchgitlocal/default.nix
@@ -1,27 +1,26 @@
 { runCommand, git, nix }: src:
 
 let
+  tmpFolder =  "/tmp/fetchgitlocal-${builtins.toString currentTime}";
+  currentTime = builtins.currentTime; # impure, do every time
+
   srcStr = toString src;
 
-  # Adds the current directory (respecting ignored files) to the git store, and returns the hash
+  # Adds the current directory in the index (respecting ignored files) to the git store,
+  # and returns the hash
   gitHashFile = runCommand "put-in-git" {
       nativeBuildInputs = [ git ];
-      dummy = builtins.currentTime; # impure, do every time
+      dummy = currentTime;
       preferLocalBuild = true;
     } ''
-      cd ${srcStr}
-      DOT_GIT=$(git rev-parse --resolve-git-dir .git) # path to repo
-
-      cp $DOT_GIT/index $DOT_GIT/index-user # backup index
-      git reset # reset index
-      git add . # add current directory
-
-      # hash of current directory
-      # remove trailing newline
-      git rev-parse $(git write-tree) \
-        | tr -d '\n' > $out
-
-      mv $DOT_GIT/index-user $DOT_GIT/index # restore index
+      # we need write access to update index
+      cp -r ${srcStr}/.git ${tmpFolder}
+      chmod a+w ${tmpFolder}
+      export GIT_DIR=${tmpFolder}
+
+      # `tr` to remove trailing newline
+      res="$(git rev-parse --show-prefix)"
+      git write-tree --prefix="$res" | tr -d '\n' > $out
     '';
 
   gitHash = builtins.readFile gitHashFile; # cache against git hash
@@ -32,9 +31,13 @@ let
     } ''
       mkdir $out
 
+      # git annoyingly breaks without doing this since the hash does
+      # not correspond to repo root.
+      cd $(git -C ${srcStr} rev-parse --show-toplevel)
+
       # dump tar of *current directory* at given revision
-      git -C ${srcStr} archive --format=tar ${gitHash} \
-        | tar xf - -C $out
+      hash="${gitHash}"
+      git archive --format=tar $hash | tar xv -C $out
     '';
 
 in nixPath
