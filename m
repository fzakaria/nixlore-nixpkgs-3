From: "Igor Pashev" <pashev.igor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-git: Don't use --tmpdir for mktemp
Date: Wed, 27 Aug 2014 08:54:37 +0000
Message-ID: <3806.patch.e52422a498a4@nixpkgs.nixlore.dev>
In-Reply-To: <3806@nixpkgs.nixlore.dev>
References: <3806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3806/commits/e52422a498a46a7176e1efff9528e185ead0b1e4
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No --tmpdir for Darwin

Related to f83af95f8a54d0375ac6e159b663de887ba5b6a6:

    build-support: Use mktemp -d in nix-prefetch-*.
---
 pkgs/build-support/fetchgit/nix-prefetch-git | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 0d2536e225c3..6104a25de3b4 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -256,7 +256,8 @@ else
   # download the file and add it to the store.
   if test -z "$finalPath"; then
 
-      tmpPath="$(mktemp --tmpdir -d git-checkout-tmp-XXXXXXXX)"
+      TMPDIR=${TMPDIR:-/tmp}
+      tmpPath="$(mktemp -d ${TMPDIR}/git-checkout-tmp-XXXXXXXX)"
       trap "rm -rf \"$tmpPath\"" EXIT
 
       tmpFile="$tmpPath/git-export"
