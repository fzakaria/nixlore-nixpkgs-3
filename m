From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib, treewide: use `repoRevToName` in `fetchgit` and `fetchhg`, homogenize `name`s in `fetchsvn`
Date: Wed, 07 Nov 2018 08:57:56 +0000
Message-ID: <49862.patch.831165227f7f@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862/commits/831165227f7f1102f76f571920fd4fd00da2707b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In effect, this homogenizes derivation names produced by all `fetch*` functions
so that switching from, e.g., `fetchFromGitHub` to `fetchgit` would be a noop
(assuming the content hash does not change, which is not always the case for
`fetchFromGitHub` since GitHub uses `git archive` internally and `fetchgit`
does not) with all `config.fetchedSourceNameDefault` setting values except for
`"full"`.
---
 pkgs/build-support/fetchgit/default.nix | 13 ++-----------
 pkgs/build-support/fetchhg/default.nix  |  5 +++--
 pkgs/build-support/fetchsvn/default.nix |  5 ++++-
 3 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 374d55b0456c..66eb6addc153 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -1,21 +1,12 @@
 {
   lib,
+  repoRevToNameMaybe,
   stdenvNoCC,
   git,
   git-lfs,
   cacert,
 }:
 
-let
-  urlToName =
-    url: rev:
-    let
-      shortRev = lib.sources.shortRev rev;
-      appendShort = lib.optionalString ((builtins.match "[a-f0-9]*" rev) != null) "-${shortRev}";
-    in
-    "${lib.sources.urlToName url}${appendShort}";
-in
-
 lib.makeOverridable (
   lib.fetchers.withNormalizedHash { } (
     # NOTE Please document parameter additions or changes in
@@ -24,7 +15,7 @@ lib.makeOverridable (
       url,
       tag ? null,
       rev ? null,
-      name ? urlToName url (lib.revOrTag rev tag),
+      name ? repoRevToNameMaybe url (lib.revOrTag rev tag) "git",
       leaveDotGit ? deepClone || fetchTags,
       outputHash ? lib.fakeHash,
       outputHashAlgo ? null,
diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index dd6a8cfa87be..1fc069f0411a 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
+  repoRevToNameMaybe,
   stdenvNoCC,
   mercurial,
 }:
 {
-  name ? null,
   url,
   rev ? null,
+  name ? repoRevToNameMaybe url rev "hg",
   sha256 ? null,
   hash ? null,
   fetchSubrepos ? false,
@@ -18,7 +19,7 @@ if hash != null && sha256 != null then
 else
   # TODO: statically check if mercurial as the https support if the url starts with https.
   stdenvNoCC.mkDerivation {
-    name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
+    inherit name;
     builder = ./builder.sh;
     nativeBuildInputs = [ mercurial ];
 
diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 156c360986f3..906eea480ac4 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   stdenvNoCC,
   buildPackages,
   cacert,
@@ -36,8 +37,10 @@ let
         # ../repo (no trunk) -> repo
         else
           head path;
+      kind = config.fetchedSourceNameDefault;
+      suffix = lib.optionalString (kind == "full") "-svn";
     in
-    "${repoName}-r${toString rev}";
+    if kind == "source" then "source" else "${repoName}-r${toString rev}${suffix}-source";
 in
 
 {
