From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lib/filesystem: add stripRoot
Date: Sun, 13 Jan 2019 15:33:05 +0000
Message-ID: <53879.patch.173b4596d340@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879/commits/173b4596d340a4415a1a2d86aa515cbbe03de966
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix    |  1 +
 lib/filesystem.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)

diff --git a/lib/default.nix b/lib/default.nix
index 40116063bf24..d18b8b0f96f0 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -71,6 +71,7 @@ let
       zipAttrsWithNames zipAttrsWith zipAttrs recursiveUpdateUntil
       recursiveUpdate matchAttrs overrideExisting getOutput getBin
       getLib getDev chooseDevOutputs zipWithNames zip;
+    inherit (filesystem) stripRoot;
     inherit (lists) singleton foldr fold foldl foldl' imap0 imap1
       concatMap flatten remove findSingle findFirst any all count
       optional optionals toList range partition zipListsWith zipLists
diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index fc35a1a72c64..d70c39de1571 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -1,4 +1,9 @@
 { lib }:
+
+let
+  inherit (builtins) attrNames head readDir;
+in
+
 { # haskellPathsInDir : Path -> Map String Path
   # A map of all haskell packages defined in the given path,
   # identified by having a cabal file with the same name as the
@@ -42,4 +47,15 @@
               type = (builtins.readDir parent).${base} or null;
           in file == /. || type == "directory";
     in go (if isDir then file else parent);
+
+  /* Given a dir, return absolute path to its first child as a string.
+
+     Example:
+       stripRoot (runCommand "dir" {} ''
+         mkdir -p $out/a
+         touch $out/a/b
+       '')
+       => "/nix/store/alnqnc3hfhnk72cjhs1xz7xkwgl6k6xz-dir/a"
+  */
+  stripRoot = dir: dir + "/" + head (attrNames (readDir dir));
 }
