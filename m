From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/38] nixos-enter: Don't mount special filesystems
Date: Mon, 05 Feb 2018 19:08:33 +0000
Message-ID: <34636.patch.f9e64dbe7647@nixpkgs.nixlore.dev>
In-Reply-To: <34636@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636/commits/f9e64dbe764745f05ccf5ac458e804044196f571
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The activation script already does this.
---
 nixos/modules/installer/tools/nixos-enter.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
index c5c7963b29f3..96b6a017b810 100644
--- a/nixos/modules/installer/tools/nixos-enter.sh
+++ b/nixos/modules/installer/tools/nixos-enter.sh
@@ -45,12 +45,8 @@ while [ "$#" -gt 0 ]; do
     esac
 done
 
-# Set up some bind mounts we'll want regardless of chroot or not
-mkdir -m 0755 -p "$mountPoint/dev" "$mountPoint/proc" "$mountPoint/sys" "$mountPoint/run"
+mkdir -m 0755 -p "$mountPoint/dev"
 mount --rbind /dev "$mountPoint/dev"
-mount -t proc none "$mountPoint/proc"
-mount -t sysfs none "$mountPoint/sys"
-mount -t tmpfs none "$mountPoint/run"
 
 # Run the activation script. Set $LOCALE_ARCHIVE to supress some Perl locale warnings.
 LOCALE_ARCHIVE=$system/sw/lib/locale/locale-archive chroot "$mountPoint" "$system/activate" >&2
