From: "uzska" <josephbdjoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added line SCSI_SAS_ATA y on line 62
Date: Sat, 18 Oct 2014 20:36:35 +0000
Message-ID: <4587.patch.0fa57137cfba@nixpkgs.nixlore.dev>
In-Reply-To: <4587@nixpkgs.nixlore.dev>
References: <4587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4587/commits/0fa57137cfba3fe1bc9c9acc63c5bd30672c1123
X-GitHub-Login: uzska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kernel change will make the nixOS live cd detect the hard drive upon boot.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index d5c754eebc7b..dd8e8e9d6888 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -59,6 +59,7 @@ with stdenv.lib;
   ''}
   SCSI_LOWLEVEL y # enable lots of SCSI devices
   SCSI_LOWLEVEL_PCMCIA y
+  SCSI_SAS_ATA y  # added to enable detection of hard drive
   SPI y # needed for many devices
   SPI_MASTER y
   WAN y
