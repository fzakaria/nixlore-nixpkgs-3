From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/make-ext4: refactor block/blocksize/free formatting
Date: Thu, 30 May 2019 16:11:06 +0000
Message-ID: <62262.patch.c39017a38674@nixpkgs.nixlore.dev>
In-Reply-To: <62262@nixpkgs.nixlore.dev>
References: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262/commits/c39017a3867423e7a5d09a9968a035b90b2c9deb
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-ext4-fs.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index ecad34605593..8adb8a6363fc 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -59,14 +59,15 @@ pkgs.stdenv.mkDerivation {
       (
         # Resizes **snugly** to its actual limits (or closer to)
         free=$(dumpe2fs $out | grep '^Free blocks:')
+        free=$((''${free##*:})) # format the number
         blocksize=$(dumpe2fs $out | grep '^Block size:')
+        blocksize=$((''${blocksize##*:})) # format the number
         blocks=$(dumpe2fs $out | grep '^Block count:')
-        blocks=$((''${blocks##*:})) # format the number.
-        blocksize=$((''${blocksize##*:})) # format the number.
         # System can't boot with 0 blocks free.
         # Add 16MiB of free space
         fudge=$(( 16 * 1024 * 1024 / blocksize ))
-        size=$(( blocks - ''${free##*:} + fudge ))
+        blocks=$((''${blocks##*:})) # format the number
+        size=$(( blocks - free + fudge ))
 
         echo "Resizing from $blocks blocks to $size blocks. (~ $((size*blocksize/1024/1024))MiB)"
         resize2fs $out -f $size
