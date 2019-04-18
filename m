From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/build-support: provide useful names in more fetchers
Date: Thu, 18 Apr 2019 23:16:09 +0000
Message-ID: <59858.patch.1679aa6dc81d@nixpkgs.nixlore.dev>
In-Reply-To: <59858@nixpkgs.nixlore.dev>
References: <59858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59858/commits/1679aa6dc81d09b9b2f19b2f5f984ed9afea15fc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchbitbucket/default.nix   | 2 +-
 pkgs/build-support/fetchbzr/default.nix         | 6 ++----
 pkgs/build-support/fetchcvs/default.nix         | 7 ++++---
 pkgs/build-support/fetchdarcs/default.nix       | 7 +++----
 pkgs/build-support/fetchgithub/default.nix      | 2 +-
 pkgs/build-support/fetchgitlab/default.nix      | 2 +-
 pkgs/build-support/fetchgitlocal/default.nix    | 2 +-
 pkgs/build-support/fetchrepoorcz/default.nix    | 2 +-
 pkgs/build-support/fetchsavannah/default.nix    | 2 +-
 pkgs/build-support/fetchsvnrevision/default.nix | 4 ++--
 pkgs/build-support/fetchsvnssh/default.nix      | 2 +-
 pkgs/build-support/fetchzip/default.nix         | 2 +-
 12 files changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/fetchbitbucket/default.nix b/pkgs/build-support/fetchbitbucket/default.nix
index a99f72e9eaa7..bb896d215178 100644
--- a/pkgs/build-support/fetchbitbucket/default.nix
+++ b/pkgs/build-support/fetchbitbucket/default.nix
@@ -1,6 +1,6 @@
 { fetchzip }:
 
-{ owner, repo, rev, name ? "source"
+{ owner, repo, rev, name ? "${repo}-${builtins.substring 0 10 rev}"
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchbzr/default.nix b/pkgs/build-support/fetchbzr/default.nix
index f9250de4ee07..8018ee653075 100644
--- a/pkgs/build-support/fetchbzr/default.nix
+++ b/pkgs/build-support/fetchbzr/default.nix
@@ -1,9 +1,7 @@
 { stdenvNoCC, bazaar }:
-{ url, rev, sha256 }:
+{ url, rev, sha256, name ? "bzr-export" }:
 
 stdenvNoCC.mkDerivation {
-  name = "bzr-export";
-
   builder = ./builder.sh;
   nativeBuildInputs = [ bazaar ];
 
@@ -11,5 +9,5 @@ stdenvNoCC.mkDerivation {
   outputHashMode = "recursive";
   outputHash = sha256;
   
-  inherit url rev;
+  inherit url rev name;
 }
diff --git a/pkgs/build-support/fetchcvs/default.nix b/pkgs/build-support/fetchcvs/default.nix
index 1f7947d4d452..2a5fae6cdd36 100644
--- a/pkgs/build-support/fetchcvs/default.nix
+++ b/pkgs/build-support/fetchcvs/default.nix
@@ -5,10 +5,11 @@
 
 {stdenvNoCC, cvs, openssh}:
 
-{cvsRoot, module, tag ? null, date ? null, sha256}:
+{cvsRoot, module, tag ? null, date ? null, sha256
+, name ? "${module}-${if tag != null then tag else if date != null then date else "NOW"}"
+}:
 
 stdenvNoCC.mkDerivation {
-  name = "cvs-export";
   builder = ./builder.sh;
   nativeBuildInputs = [cvs openssh];
 
@@ -16,5 +17,5 @@ stdenvNoCC.mkDerivation {
   outputHashMode = "recursive";
   outputHash = sha256;
 
-  inherit cvsRoot module sha256 tag date;
+  inherit cvsRoot module sha256 tag date name;
 }
diff --git a/pkgs/build-support/fetchdarcs/default.nix b/pkgs/build-support/fetchdarcs/default.nix
index 02777c9900dc..3ff1f85c3ca7 100644
--- a/pkgs/build-support/fetchdarcs/default.nix
+++ b/pkgs/build-support/fetchdarcs/default.nix
@@ -1,12 +1,11 @@
-{stdenvNoCC, darcs, cacert}:
+{stdenvNoCC, lib, darcs, cacert}:
 
-{url, rev ? null, context ? null, md5 ? "", sha256 ? ""}:
+{url, rev ? null, context ? null, md5 ? "", sha256 ? "", name ? "${baseNameOf url}" + (lib.optional (rev != null) "-${rev}")}:
 
 if md5 != "" then
   throw "fetchdarcs does not support md5 anymore, please use sha256"
 else
 stdenvNoCC.mkDerivation {
-  name = "fetchdarcs";
   builder = ./builder.sh;
   nativeBuildInputs = [cacert darcs];
 
@@ -14,5 +13,5 @@ stdenvNoCC.mkDerivation {
   outputHashMode = "recursive";
   outputHash = sha256;
 
-  inherit url rev context;
+  inherit url rev context name;
 }
diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 66671dd0a6ae..51a435550645 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchgit, fetchzip }:
 
-{ owner, repo, rev, name ? "source"
+{ owner, repo, rev, name ? "${repo}-${builtins.substring 0 10 rev}"
 , fetchSubmodules ? false, private ? false
 , githubBase ? "github.com", varPrefix ? null
 , ... # For hash agility
diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
index be110cf8393e..2de40c5c5251 100644
--- a/pkgs/build-support/fetchgitlab/default.nix
+++ b/pkgs/build-support/fetchgitlab/default.nix
@@ -1,7 +1,7 @@
 { fetchzip, lib }:
 
 # gitlab example
-{ owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null
+{ owner, repo, rev, domain ? "gitlab.com", name ? "${repo}-${builtins.substring 0 10 rev}", group ? null
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchgitlocal/default.nix b/pkgs/build-support/fetchgitlocal/default.nix
index fa1945775537..a0b28af0a3a0 100644
--- a/pkgs/build-support/fetchgitlocal/default.nix
+++ b/pkgs/build-support/fetchgitlocal/default.nix
@@ -26,7 +26,7 @@ let
 
   gitHash = builtins.readFile gitHashFile; # cache against git hash
 
-  nixPath = runCommand "put-in-nix" {
+  nixPath = runCommand "${baseNameOf srcStr}" {
       nativeBuildInputs = [ git ];
       preferLocalBuild = true;
     } ''
diff --git a/pkgs/build-support/fetchrepoorcz/default.nix b/pkgs/build-support/fetchrepoorcz/default.nix
index 3ac7cace0dcf..ef5e184f8613 100644
--- a/pkgs/build-support/fetchrepoorcz/default.nix
+++ b/pkgs/build-support/fetchrepoorcz/default.nix
@@ -1,7 +1,7 @@
 { fetchzip }:
 
 # gitweb example, snapshot support is optional in gitweb
-{ repo, rev, name ? "source"
+{ repo, rev, name ? "${repo}-${builtins.substring 0 10 rev}"
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchsavannah/default.nix b/pkgs/build-support/fetchsavannah/default.nix
index 994922a58679..35a3f889d6ec 100644
--- a/pkgs/build-support/fetchsavannah/default.nix
+++ b/pkgs/build-support/fetchsavannah/default.nix
@@ -1,7 +1,7 @@
 { fetchzip }:
 
 # cgit example, snapshot support is optional in cgit
-{ repo, rev, name ? "source"
+{ repo, rev, name ? "repo-${builtins.substring 0 10 rev}"
 , ... # For hash agility
 }@args: fetchzip ({
   inherit name;
diff --git a/pkgs/build-support/fetchsvnrevision/default.nix b/pkgs/build-support/fetchsvnrevision/default.nix
index 288451a225c7..5e91d1bfa35f 100644
--- a/pkgs/build-support/fetchsvnrevision/default.nix
+++ b/pkgs/build-support/fetchsvnrevision/default.nix
@@ -1,5 +1,5 @@
 runCommand: subversion: repository:
-  import (runCommand "head-revision"
+  import (runCommand "${baseNameOf repository}-head-revision"
     { buildInputs = [ subversion ];
       dummy = builtins.currentTime;
     }
@@ -7,4 +7,4 @@ runCommand: subversion: repository:
       rev=$(echo p | svn ls -v --depth empty  ${repository} |awk '{ print $1 }')
       echo "[ \"$rev\" ]" > $out
       echo Latest revision is $rev
-    '')
\ No newline at end of file
+    '')
diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
index fbd74efd750a..9586f8a378b9 100644
--- a/pkgs/build-support/fetchsvnssh/default.nix
+++ b/pkgs/build-support/fetchsvnssh/default.nix
@@ -6,7 +6,7 @@ if md5 != "" then
   throw "fetchsvnssh does not support md5 anymore, please use sha256"
 else
 stdenvNoCC.mkDerivation {
-  name = "svn-export-ssh";
+  name = "svn-export-${baseNameOf url}";
   builder = ./builder.sh;
   nativeBuildInputs = [subversion expect];
 
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index f1b9b9290d4c..ea8d2d4749bd 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -11,7 +11,7 @@
   stripRoot ? true
 , url
 , extraPostFetch ? ""
-, name ? "source"
+, name ? baseNameOf url
 , ... } @ args:
 
 (fetchurl ({
