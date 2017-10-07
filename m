From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openafs-client: don't remove kernel module on stop
Date: Sat, 07 Oct 2017 09:37:37 +0000
Message-ID: <30183.patch.912ec467dbf9@nixpkgs.nixlore.dev>
In-Reply-To: <30183@nixpkgs.nixlore.dev>
References: <30183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30183/commits/912ec467dbf94ec0b62a6894e0d044a877a6724d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it cannot re-insert the kernel module after a kernel upgrade
when boot kernel != running kernel.
---
 .../services/network-filesystems/openafs-client/default.nix      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/openafs-client/default.nix b/nixos/modules/services/network-filesystems/openafs-client/default.nix
index 94f93162cfee..0946e379e796 100644
--- a/nixos/modules/services/network-filesystems/openafs-client/default.nix
+++ b/nixos/modules/services/network-filesystems/openafs-client/default.nix
@@ -93,7 +93,6 @@ in
       preStop = ''
         ${pkgs.utillinux}/bin/umount /afs
         ${openafsPkgs}/sbin/afsd -shutdown
-        ${pkgs.kmod}/sbin/rmmod libafs
       '';
     };
   };
