From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/make-ext4: do not run resize2fs
Date: Thu, 30 May 2019 16:11:07 +0000
Message-ID: <62262.patch.f11c7240d4c4@nixpkgs.nixlore.dev>
In-Reply-To: <62262@nixpkgs.nixlore.dev>
References: <62262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62262/commits/f11c7240d4c481265064515fb253b06e1b660880
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-ext4-fs.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 8adb8a6363fc..7e5c3cfe4488 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -63,14 +63,12 @@ pkgs.stdenv.mkDerivation {
         blocksize=$(dumpe2fs $out | grep '^Block size:')
         blocksize=$((''${blocksize##*:})) # format the number
         blocks=$(dumpe2fs $out | grep '^Block count:')
-        # System can't boot with 0 blocks free.
-        # Add 16MiB of free space
-        fudge=$(( 16 * 1024 * 1024 / blocksize ))
         blocks=$((''${blocks##*:})) # format the number
+        # System can't boot with 0 blocks free. Also, Aarch64 build of resize2fs
+        # will sometimes complain about "No space left on device" unless there
+        # is some fudge factor (likely an upstream bug). Add 128 MiB of free space.
+        fudge=$(( 128 * 1024 * 1024 / blocksize ))
         size=$(( blocks - free + fudge ))
-
-        echo "Resizing from $blocks blocks to $size blocks. (~ $((size*blocksize/1024/1024))MiB)"
-        resize2fs $out -f $size
       )
 
       # And a final fsck, because of the previous truncating.
