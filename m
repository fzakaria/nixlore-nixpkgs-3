From: "Ava Barron" <mztriz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SC2086: Double quote to prevent globbing and word splitting.
Date: Mon, 29 Oct 2018 21:45:08 +0000
Message-ID: <49427.patch.a49ecfbbaad3@nixpkgs.nixlore.dev>
In-Reply-To: <49427@nixpkgs.nixlore.dev>
References: <49427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49427/commits/a49ecfbbaad34c6e2caf507fc84d3040edeacc6a
X-GitHub-Login: asbarron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SC2086: Double quote to prevent globbing and word splitting.
---
 nixos/lib/make-system-tarball.sh | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
index 1a52a284a257..90bdcdbe9565 100644
--- a/nixos/lib/make-system-tarball.sh
+++ b/nixos/lib/make-system-tarball.sh
@@ -1,9 +1,9 @@
-source $stdenv/setup
+source "$stdenv/setup"
 
 sources_=($sources)
 targets_=($targets)
 
-echo $objects
+echo "$objects"
 objects=($objects)
 symlinks=($symlinks)
 
@@ -26,7 +26,7 @@ done
 
 # Add the closures of the top-level store objects.
 mkdir -p nix/store
-storePaths=$(perl $pathsFromGraph closure-*)
+storePaths=$(perl "$pathsFromGraph" closure-*)
 for i in $storePaths; do
     cp -a "$i" "${i:1}"
 done
@@ -35,26 +35,26 @@ done
 # TODO tar ruxo
 # Also include a manifest of the closures in a format suitable for
 # nix-store --load-db.
-printRegistration=1 perl $pathsFromGraph closure-* > nix-path-registration
+printRegistration=1 perl "$pathsFromGraph" closure-* > nix-path-registration
 
 # Add symlinks to the top-level store objects.
 for ((n = 0; n < ${#objects[*]}; n++)); do
     object=${objects[$n]}
     symlink=${symlinks[$n]}
     if test "$symlink" != "none"; then
-        mkdir -p $(dirname ./$symlink)
-        ln -s $object ./$symlink
+        mkdir -p $(dirname ./"$symlink")
+        ln -s $object ./"$symlink"
     fi
 done
 
-$extraCommands
+"$extraCommands"
 
-mkdir -p $out/tarball
+mkdir -p "$out/tarball"
 
 rm env-vars
 
-time tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c * $extraArgs | $compressCommand > $out/tarball/$fileName.tar${extension}
+time tar --sort=name --mtime='@1' --owner=0 --group=0 --numeric-owner -c * "$extraArgs" | "$compressCommand" > "$out/tarball/$fileName.tar${extension}"
 
 mkdir -p $out/nix-support
-echo $system > $out/nix-support/system
-echo "file system-tarball $out/tarball/$fileName.tar${extension}" > $out/nix-support/hydra-build-products
+echo "$system" > $out/nix-support/system
+echo "file system-tarball $out/tarball/$fileName.tar${extension}" > "$out/nix-support/hydra-build-products"
