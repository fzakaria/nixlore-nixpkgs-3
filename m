From: "Guillaume Maudoux" <guillaume.maudoux@uclouvain.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchers: use a meaningful name
Date: Thu, 20 Jun 2019 23:49:54 +0000
Message-ID: <63596.patch.7b22912b0d83@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596/commits/7b22912b0d835e113c52879a3e27a533873b8842
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                               | 2 +-
 lib/sources.nix                               | 9 +++++++++
 pkgs/build-support/fetchbitbucket/default.nix | 4 ++--
 pkgs/build-support/fetchgithub/default.nix    | 2 +-
 pkgs/build-support/fetchgitlab/default.nix    | 2 +-
 pkgs/build-support/fetchrepoorcz/default.nix  | 4 ++--
 pkgs/build-support/fetchsavannah/default.nix  | 4 ++--
 pkgs/build-support/fetchzip/default.nix       | 3 ---
 8 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 3efaaf0f8f9e..f7c8952baa11 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -99,7 +99,7 @@ let
     inherit (sources) pathType pathIsDirectory cleanSourceFilter
       cleanSource sourceByRegex sourceFilesBySuffices
       commitIdFromGitRepo cleanSourceWith pathHasContext
-      canCleanSource;
+      canCleanSource sourceName;
     inherit (modules) evalModules closeModules unifyModuleSyntax
       applyIfFunction unpackSubmodule packSubmodule mergeModules
       mergeModules' mergeOptionDecls evalOptionValue mergeDefinitions
diff --git a/lib/sources.nix b/lib/sources.nix
index 0ffadea8f1bc..17d83362a0c8 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -101,4 +101,13 @@ rec {
   pathHasContext = builtins.hasContext or (lib.hasPrefix builtins.storeDir);
 
   canCleanSource = src: src ? _isLibCleanSourceWith || !(pathHasContext (toString src));
+
+  sourceName = repo: rev: let
+    baseRevision = baseNameOf rev;
+    baseName = baseNameOf repo;
+    isHash = rev: null != builtins.match "[0-9a-z]{30,}" rev;
+    shortRev = if isHash baseRevision
+      then lib.substring 0 10 baseRevision
+      else lib.removePrefix "-" (lib.removePrefix baseName baseRevision);
+  in "${baseName}-${shortRev}-source";
 }
diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index a99f72e9eaa7..dfeafa6ae6cf 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -1,6 +1,6 @@
-{ fetchzip }:
+{ lib, fetchzip }:
 
-{ owner, repo, rev, name ? "source"
+{ owner, repo, rev, name ? (lib.sourceName repo rev)
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 66671dd0a6ae..302be292a2c4 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchgit, fetchzip }:
 
-{ owner, repo, rev, name ? "source"
+{ owner, repo, rev, name ? (lib.sourceName repo rev)
 , fetchSubmodules ? false, private ? false
 , githubBase ? "github.com", varPrefix ? null
 , ... # For hash agility
diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index be110cf8393e..d2e1db0f3f34 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -1,7 +1,7 @@
 { fetchzip, lib }:
 
 # gitlab example
-{ owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null
+{ owner, repo, rev, domain ? "gitlab.com", name ? (lib.sourceName repo rev), group ? null
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchrepoorcz/default.nix b/pkgs/build-support/fetchrepoorcz/default.nix
index 3ac7cace0dcf..54ec58408c74 100644
--- a/pkgs/build-support/fetchrepoorcz/default.nix
+++ b/pkgs/build-support/fetchrepoorcz/default.nix
@@ -1,7 +1,7 @@
-{ fetchzip }:
+{ lib, fetchzip }:
 
 # gitweb example, snapshot support is optional in gitweb
-{ repo, rev, name ? "source"
+{ repo, rev, name ? (lib.sourceName repo rev)
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index 994922a58679..96f5d3ff8294 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -1,7 +1,7 @@
-{ fetchzip }:
+{ lib, fetchzip }:
 
 # cgit example, snapshot support is optional in cgit
-{ repo, rev, name ? "source"
+{ repo, rev, name ? (lib.sourceName repo rev)
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index c61df8ceb001..bb03573c16db 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -11,12 +11,9 @@
   stripRoot ? true
 , url
 , extraPostFetch ? ""
-, name ? "source"
 , ... } @ args:
 
 (fetchurl ({
-  inherit name;
-
   recursiveHash = true;
 
   downloadToTemp = true;
