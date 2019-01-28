From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchgit: allow configuring credential.helper for private git repos
Date: Mon, 28 Jan 2019 18:11:26 +0000
Message-ID: <54826.patch.624d03176719@nixpkgs.nixlore.dev>
In-Reply-To: <54826@nixpkgs.nixlore.dev>
References: <54826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54826/commits/624d0317671960313936d850e13c65a25d499447
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running something like this:

    $ export NIX_PREFETCH_GIT_CREDENTIAL_HELPER="netrc -f $HOME/.netrc"
    $ nix-build -A something-with-private-git-repo

such that fetchgit can obtain credentials to a private git
repository. Tested successfully on darwin with GitHub using an API key
password to fetch a private repo over https. See gitcredentials [1].

Alternative is something like fetchgitPrivate [2] which requires SSH keys.

[1] https://git-scm.com/docs/gitcredentials
[2] https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/private.nix
---
 pkgs/build-support/fetchgit/default.nix      | 2 +-
 pkgs/build-support/fetchgit/nix-prefetch-git | 5 +++++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 256c86748d28..ea7ae4e05491 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -64,7 +64,7 @@ stdenvNoCC.mkDerivation {
   GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
   impureEnvVars = stdenvNoCC.lib.fetchers.proxyImpureEnvVars ++ [
-    "GIT_PROXY_COMMAND" "SOCKS_SERVER"
+    "GIT_PROXY_COMMAND" "NIX_PREFETCH_GIT_CREDENTIAL_HELPER" "SOCKS_SERVER"
   ];
 
   inherit preferLocalBuild;
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index fa4e504c908f..c0747ae0ab2f 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -11,6 +11,7 @@ leaveDotGit=$NIX_PREFETCH_GIT_LEAVE_DOT_GIT
 fetchSubmodules=
 builder=
 branchName=$NIX_PREFETCH_GIT_BRANCH_NAME
+credential_helper="$NIX_PREFETCH_GIT_CREDENTIAL_HELPER"
 
 # ENV params
 out=${out:-}
@@ -100,6 +101,10 @@ init_remote(){
     git init
     git remote add origin "$url"
     ( [ -n "$http_proxy" ] && git config http.proxy "$http_proxy" ) || true
+
+    # on darwin, system git config sets credential.helper to osxkeychain, which pops up an annoying dialog "a keychain cannot be found to store $user"
+    [ -n "$credential_helper" ] && export GIT_CONFIG_NOSYSTEM=1 || true
+    ( [ -n "$credential_helper" ] && git config credential.helper "$credential_helper" ) || true
 }
 
 # Return the reference of an hash if it exists on the remote repository.
