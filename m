From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] os-prober: add missing dmraid dependency
Date: Thu, 02 Jan 2020 21:19:39 +0000
Message-ID: <76843.patch.4de6c4dac7e3@nixpkgs.nixlore.dev>
In-Reply-To: <76843@nixpkgs.nixlore.dev>
References: <76843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76843/commits/4de6c4dac7e39646e6a7c0da7866c64573af1f8a
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is not done, dmraid is likely to not find OSes on RAID.
---
 pkgs/tools/misc/os-prober/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
index 3b5d4934dab3..c776144a40d0 100644
--- a/pkgs/tools/misc/os-prober/default.nix
+++ b/pkgs/tools/misc/os-prober/default.nix
@@ -6,6 +6,7 @@ cryptsetup, # cryptsetup
 libuuid,    # blkid and blockdev
 udev,    # udevadm udevinfo
 ntfs3g,     # ntfs3g
+dmraid,     # dmraid
 lvm2        # lvs
 }:
 
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     done;
     for file in $out/bin/*; do
       wrapProgram $file \
-        --suffix PATH : ${stdenv.lib.makeBinPath [ grub2 udev coreutils cryptsetup libuuid ntfs3g lvm2 ]} \
+        --suffix PATH : ${stdenv.lib.makeBinPath [ grub2 udev coreutils cryptsetup libuuid ntfs3g lvm2 dmraid ]} \
         --run "[ -d /var/lib/os-prober ] || mkdir /var/lib/os-prober"
     done;
   '';
