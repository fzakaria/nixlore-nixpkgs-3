From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 02:43:21 +0000
Message-ID: <4107.patch.c644bba12415@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107/commits/c644bba1241579ccd6e44ff4b05703c67c3268b0
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* nix-prefetch-hg:
  - disable SSL cert checking via --insecure flag
* nix-prefetch-git:
  - disable SSL cert checking via GIT_SSL_NO_VERIFY=true
  - print hash in base32 by default
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 5 +++++
 pkgs/build-support/fetchhg/nix-prefetch-hg   | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 4f9dd2ac272b..e3cf5e9013d1 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -1,5 +1,7 @@
 #! /bin/sh -e
 
+export GIT_SSL_NO_VERIFY=true
+
 url=
 rev=
 expHash=
@@ -77,6 +79,9 @@ Options:
 if test -z "$url"; then
   usage
 fi
+if test -z "$hashFormat"; then
+  hashFormat=--base32
+fi
 
 
 init_remote(){
diff --git a/pkgs/build-support/fetchhg/nix-prefetch-hg b/pkgs/build-support/fetchhg/nix-prefetch-hg
index a8916176f8af..2c947e8b23fd 100755
--- a/pkgs/build-support/fetchhg/nix-prefetch-hg
+++ b/pkgs/build-support/fetchhg/nix-prefetch-hg
@@ -43,7 +43,7 @@ if test -z "$finalPath"; then
     # Perform the checkout.
     if [[ $url != /* ]]; then
       tmpClone=$tmpPath/hg-clone
-      hg clone -q -y -U "$url" $tmpClone >&2
+      hg clone --insecure -q -y -U "$url" $tmpClone >&2
     else
       tmpClone=$url
     fi
