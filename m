From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] Remove leaveDotGit/deepClone
Date: Thu, 04 Jul 2019 22:53:36 +0000
Message-ID: <64319.patch.9d1bbd9a7a32@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/9d1bbd9a7a329fe58fdc5f95d1f900516d54e004
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 6fe2f33ee11e..e4a65a1507f5 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -19,15 +19,11 @@ let
 
     src = fetchgit {
       url = "http://root.cern.ch/git/clang.git";
-
       # This commit has the tag cling-0.7 so we use it, even though cpt.py
       # tries to use refs/tags/cling-patches-rrelease_50
       rev = "354b25b5d915ff3b1946479ad07f3f2768ea1621";
       branchName = "cling-patches";
-
-      sha256 = "181xfci1r9bs8r9grj9wbgi95sy85dj2nc6ggw9yjlhx94d0412y";
-      leaveDotGit = true;
-      deepClone = true;
+      sha256 = "0q8q2nnvjx3v59ng0q3qqqhzmzf4pmfqqiy3rz1f3drx5w3lgyjg";
     };
 
     clingSrc = fetchgit {
