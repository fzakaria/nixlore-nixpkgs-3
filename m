From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: respect $SSL_CERT_FILE
Date: Thu, 14 Apr 2016 11:43:27 +0000
Message-ID: <14617.c209893443@nixpkgs.nixlore.dev>
In-Reply-To: <14617@nixpkgs.nixlore.dev>
References: <14617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14617#issuecomment-209893443
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, while we're at it, we could get rid of the custom env var in fetchgit perhaps:

``` diff
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 7f98c97..9310e34 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation {

   inherit url rev leaveDotGit fetchSubmodules deepClone branchName;

-  GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

   impureEnvVars = [
     # We borrow these environment variables from the caller to allow
```
