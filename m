From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix nix-prefetch-zip
Date: Sun, 06 Jul 2014 21:42:30 +0000
Message-ID: <3199.patch.fbefff7e5bb3@nixpkgs.nixlore.dev>
In-Reply-To: <3199@nixpkgs.nixlore.dev>
References: <3199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3199/commits/fbefff7e5bb3f82169aa71a4a264993ab6ffaa5f
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the `nix-prefetch-zip` script: `fetchzip` removes the `.zip` and
`.tar.gz` suffixes from the store name, whereas this script did not.
---
 pkgs/build-support/fetchzip/nix-prefetch-zip | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/nix-prefetch-zip b/pkgs/build-support/fetchzip/nix-prefetch-zip
index 76255ab36747..ba37aef7d230 100755
--- a/pkgs/build-support/fetchzip/nix-prefetch-zip
+++ b/pkgs/build-support/fetchzip/nix-prefetch-zip
@@ -55,6 +55,8 @@ fi
 
 if [ -z "$name" ]; then
   name=$(basename "$url")
+  name=${name%.tar.gz}
+  name=${name%.zip}
 fi
 
 if test -z "$hashType"; then
@@ -67,8 +69,9 @@ tmp=$(mktemp -d 2>/dev/null || mktemp -d -t "$$")
 trap "rm -rf '$tmp'" EXIT
 
 unpackDir=$tmp/unpacked/$name
+downloadedFile=$tmp/downloaded/$(basename $url)
 mkdir -p $unpackDir
-downloadedFile=$tmp/$name
+mkdir -p $(dirname $downloadedFile)
 
 unpackFile() {
   local curSrc="$1"
