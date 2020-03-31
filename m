From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Tue, 31 Mar 2020 01:15:02 +0000
Message-ID: <42379.c606338527@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-606338527
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One and a half years ago I decided to stop messing with this issue and rebased this commit ontop of `nixos-xx.xx` since then:
```diff
diff --git a/lib/sources.nix b/lib/sources.nix
index 51bcf5559e3..9fd09f33139 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -105,31 +105,31 @@ rec {
 
   # Get the commit id of a git repo
   # Example: commitIdFromGitRepo <nixpkgs/.git>
-  commitIdFromGitRepo =
-    let readCommitFromFile = file: path:
-      with builtins;
-        let fileName       = toString path + "/" + file;
-            packedRefsName = toString path + "/packed-refs";
-        in if lib.pathExists fileName
-           then
-             let fileContent = lib.fileContents fileName;
-                 # Sometimes git stores the commitId directly in the file but
-                 # sometimes it stores something like: «ref: refs/heads/branch-name»
-                 matchRef    = match "^ref: (.*)$" fileContent;
-             in if   matchRef == null
-                then fileContent
-                else readCommitFromFile (lib.head matchRef) path
-           # Sometimes, the file isn't there at all and has been packed away in the
-           # packed-refs file, so we have to grep through it:
-           else if lib.pathExists packedRefsName
-           then
-             let fileContent = readFile packedRefsName;
-                 matchRef    = match (".*\n([^\n ]*) " + file + "\n.*") fileContent;
-             in if   matchRef == null
-                then throw ("Could not find " + file + " in " + packedRefsName)
-                else lib.head matchRef
-           else throw ("Not a .git directory: " + path);
-    in readCommitFromFile "HEAD";
+  commitIdFromGitRepo = x: "notarealversion";
+    # let readCommitFromFile = path: file:
+    #   with builtins;
+    #     let fileName       = toString path + "/" + file;
+    #         packedRefsName = toString path + "/packed-refs";
+    #     in if lib.pathExists fileName
+    #        then
+    #          let fileContent = lib.fileContents fileName;
+    #              # Sometimes git stores the commitId directly in the file but
+    #              # sometimes it stores something like: «ref: refs/heads/branch-name»
+    #              matchRef    = match "^ref: (.*)$" fileContent;
+    #          in if   isNull matchRef
+    #             then fileContent
+    #             else readCommitFromFile path (lib.head matchRef)
+    #        # Sometimes, the file isn't there at all and has been packed away in the
+    #        # packed-refs file, so we have to grep through it:
+    #        else if lib.pathExists packedRefsName
+    #        then
+    #          let fileContent = readFile packedRefsName;
+    #              matchRef    = match (".*\n([^\n ]*) " + file + "\n.*") fileContent;
+    #          in if   isNull matchRef
+    #             then throw ("Could not find " + file + " in " + packedRefsName)
+    #             else lib.head matchRef
+    #        else throw ("Not a .git directory: " + path);
+    # in lib.flip readCommitFromFile "HEAD";
 
   pathHasContext = builtins.hasContext or (lib.hasPrefix builtins.storeDir);
```
As I recently started building my systems using the experimental flakes feature, I don't see this error anymore. So maybe we can have peace from this pesky failure mode someday?

Edit: Rereading this I'd like to clarify, that I don't want to sound demanding here. Just wanted to note that with dropping impure evaluation in flakes, we won't have this instance of https://github.com/NixOS/nix/issues/2147 anymore.
