From: "Daniel Hahler" <git@thequod.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: use non-default option values in name
Date: Sat, 07 Mar 2015 23:34:51 +0000
Message-ID: <6704.patch.d6c0fec2e621@nixpkgs.nixlore.dev>
In-Reply-To: <6704@nixpkgs.nixlore.dev>
References: <6704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6704/commits/d6c0fec2e621ef64b391d825c3d2b628ae463215
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appends "+dotgit" for leaveDotGit and "-sm" for !fetchSubmodules.

Fixes https://github.com/NixOS/nixpkgs/issues/6700.
---
 pkgs/build-support/fetchgit/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 7dd179f4c8b2..9bbd42670e72 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -41,7 +41,6 @@ in
 assert md5 != "" || sha256 != "";
 
 stdenv.mkDerivation {
-  inherit name;
   builder = ./builder.sh;
   fetcher = ./nix-prefetch-git;
   buildInputs = [git];
@@ -52,6 +51,12 @@ stdenv.mkDerivation {
 
   inherit url rev leaveDotGit fetchSubmodules;
 
+  # Append non-default options to name, to make the derivation depend on it.
+  name = if leaveDotGit && !fetchSubmodules then name + "-opt-+dotgit-sm"
+    else if leaveDotGit then name + "-opt-+dotgit"
+    else if !fetchSubmodules then name + "-opt--sm"
+    else name;
+
   GIT_SSL_CAINFO = "${cacert}/etc/ca-bundle.crt";
 
   impureEnvVars = [
