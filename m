From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fetchgit: add tag argument
Date: Sat, 17 Nov 2018 11:47:01 +0000
Message-ID: <50492.patch.312b2e14a7f2@nixpkgs.nixlore.dev>
In-Reply-To: <50492@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492/commits/312b2e14a7f26d95e78ed1c0df968a841bdd0abf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it is possible to pass `rev = tag` to fetchgit, it may result in ambiguity
when here is a branch with the same name as the tag. To be sure, we need to use
`rev = "refs/tags/${tag}"`.

Since that is quite ugly, this commit introduces a shortcut, allowing us to just
`inherit tag`.
---
 pkgs/build-support/fetchgit/default.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 9fccc27ef632..8fc387a8e5e6 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -12,14 +12,14 @@
       else "";
   in "${if matched == null then base else builtins.head matched}${appendShort}";
 in
-{ url, rev ? "HEAD", md5 ? "", sha256 ? "", leaveDotGit ? deepClone
+{ url, tag ? null, rev ? null, md5 ? "", sha256 ? "", leaveDotGit ? deepClone
 , fetchSubmodules ? true, deepClone ? false
 , branchName ? null
-, name ? urlToName url rev
+, name ? null
 , # Shell code executed after the file has been fetched
   # successfully. This can do things like check or transform the file.
   postFetch ? ""
-}:
+} @ args:
 
 /* NOTE:
    fetchgit has one problem: git fetch only works for refs.
@@ -45,11 +45,17 @@ in
 
 assert deepClone -> leaveDotGit;
 
-if md5 != "" then
+if rev != null && tag != null then
+  throw "fetchgit cannot take both tag and rev arguments"
+else if md5 != "" then
   throw "fetchgit does not support md5 anymore, please use sha256"
-else
+else let
+  revOrTag = if tag != null
+    then "refs/tags/${tag}"
+    else args.rev or "HEAD";
+in
 stdenvNoCC.mkDerivation {
-  inherit name;
+  name = args.name or (urlToName url revOrTag);
   builder = ./builder.sh;
   fetcher = "${./nix-prefetch-git}";  # This must be a string to ensure it's called with bash.
   nativeBuildInputs = [git];
@@ -58,7 +64,9 @@ stdenvNoCC.mkDerivation {
   outputHashMode = "recursive";
   outputHash = sha256;
 
-  inherit url rev leaveDotGit fetchSubmodules deepClone branchName postFetch;
+  rev = revOrTag;
+
+  inherit url leaveDotGit fetchSubmodules deepClone branchName postFetch;
 
   GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
