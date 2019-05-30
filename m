From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/make-ext4-fs: suppress missing mtab warnings
Date: Thu, 30 May 2019 16:11:05 +0000
Message-ID: <62262.patch.0110377033d7@nixpkgs.nixlore.dev>
In-Reply-To: <62262@nixpkgs.nixlore.dev>
References: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262/commits/0110377033d7a65cf89a65b4f01b34765ef1c519
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resize2fs is not the only utility complaining about missing mtab,
most e2fsprogs do that, including fsck.ext4.
---
 nixos/lib/make-ext4-fs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 47c6374c81ad..ecad34605593 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -23,6 +23,8 @@ pkgs.stdenv.mkDerivation {
 
   buildCommand =
     ''
+      export EXT2FS_NO_MTAB_OK=yes
+
       # Add the closures of the top-level store objects.
       storePaths=$(cat ${sdClosureInfo}/store-paths)
 
@@ -67,7 +69,7 @@ pkgs.stdenv.mkDerivation {
         size=$(( blocks - ''${free##*:} + fudge ))
 
         echo "Resizing from $blocks blocks to $size blocks. (~ $((size*blocksize/1024/1024))MiB)"
-        EXT2FS_NO_MTAB_OK=yes resize2fs $out -f $size
+        resize2fs $out -f $size
       )
 
       # And a final fsck, because of the previous truncating.
