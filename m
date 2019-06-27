From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add mapDir and mapDirFiles
Date: Thu, 27 Jun 2019 20:11:48 +0000
Message-ID: <63871.patch.be8467f7c709@nixpkgs.nixlore.dev>
In-Reply-To: <63871@nixpkgs.nixlore.dev>
References: <63871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63871/commits/be8467f7c709022824c500788f6d477962c12096
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  1 +
 lib/filesystem.nix | 25 ++++++++++++++++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 3efaaf0f8f9e..3c736a493422 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -134,5 +134,6 @@ let
       mergeAttrsByFuncDefaultsClean mergeAttrBy
       fakeSha256 fakeSha512
       nixType imap;
+    inherit (filesystem) filterMapDir mapDirFiles;
   });
 in lib
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index fc35a1a72c64..00dc92fe8173 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -1,5 +1,6 @@
 { lib }:
-{ # haskellPathsInDir : Path -> Map String Path
+rec {
+  # haskellPathsInDir : Path -> Map String Path
   # A map of all haskell packages defined in the given path,
   # identified by having a cabal file with the same name as the
   # directory itself.
@@ -17,6 +18,7 @@
             builtins.pathExists (value + "/${name}.cabal")
           ) root-files-with-paths;
     in builtins.listToAttrs cabal-subdirs;
+
   # locateDominatingFile :  RegExp
   #                      -> Path
   #                      -> Nullable { path : Path;
@@ -42,4 +44,25 @@
               type = (builtins.readDir parent).${base} or null;
           in file == /. || type == "directory";
     in go (if isDir then file else parent);
+
+  # filterMapDir :  ( String -> String -> Bool )
+  #              -> ( Path -> String -> a )
+  #              -> Path
+  #              -> { Path = a }
+  # This maps a function `f` over the entries filtered by `filter` in a directory located at `path`. 
+  # It doesn't recurse over subdirectories.
+  filterMapDir = filter: f: path:
+    #Sets are lexically sorted by key
+    let files = builtins.readDir path;
+        matches = lib.filterAttrs filter files;
+    in
+      builtins.mapAttrs (n: v: f (path + ("/" + n)) v) matches;
+
+  # mapDirFiles :  ( Path -> a )
+  #             -> Path
+  #             -> { Path = a }
+  # This maps a function `f` over the "regular" files in a directory located at `path`.
+  # It doesn't recurse over subdirectories.
+  mapDirFiles = f: path:
+    filterMapDir (n: v: v == "regular") (n: v: f n) path;
 }
