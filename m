From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] NixOS 18.03 install instructions: ensure partition table is correct
Date: Wed, 22 Aug 2018 20:02:27 +0000
Message-ID: <45478.patch.9e60fb4d7e70@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/9e60fb4d7e701272f9e7b670332a48ac73c6f5d0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 3559fcc0aa52..c5dac8a11a81 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -93,6 +93,7 @@
        For partitioning: <command>fdisk</command>.
 <screen>
 # fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
+> m      # <lineannotation>(ensure the first category listed is DOS (MBR), if not first use gparted to create an MSDOS partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
@@ -388,6 +389,7 @@ $ nix-env -i w3m</screen>
   <title>Commands for Installing NixOS on <filename>/dev/sda</filename></title>
 <screen>
 # fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
+> m      # <lineannotation>(ensure the first category listed is DOS (MBR), if not first use gparted to create an MSDOS partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
