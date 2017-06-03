From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/udev: replace /bin/sh with ${bash}/bin/sh
Date: Sat, 03 Jun 2017 08:29:02 +0000
Message-ID: <26344.patch.654f7564c7c4@nixpkgs.nixlore.dev>
In-Reply-To: <26344@nixpkgs.nixlore.dev>
References: <26344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26344/commits/654f7564c7c4a75c8c5e02e3234f761c63763ca8
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for bcache-tools.

Mind the '"' which will prevent bad substitution in the future in case
bcache-tools gets patched to ${bash}/bin/sh instead of /bin/sh.

Note that this substitution rule is already implemented in the handling
of udev rules that goes into the initrd (stage-1.nix).
---
 nixos/modules/services/hardware/udev.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 9f42f9e59ad5..b995c203018b 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -61,6 +61,7 @@ let
           --replace \"/sbin/mdadm \"${pkgs.mdadm}/sbin/mdadm \
           --replace \"/sbin/blkid \"${pkgs.utillinux}/sbin/blkid \
           --replace \"/bin/mount \"${pkgs.utillinux}/bin/mount \
+          --replace \"/bin/sh \"${pkgs.bash}/bin/sh \
           --replace /usr/bin/readlink ${pkgs.coreutils}/bin/readlink \
           --replace /usr/bin/basename ${pkgs.coreutils}/bin/basename
       done
