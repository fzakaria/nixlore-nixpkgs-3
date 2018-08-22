From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] NixOS 18.03 install instructions: MBR -> GPT
Date: Wed, 22 Aug 2018 20:02:28 +0000
Message-ID: <45478.patch.8e88114cf668@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/8e88114cf6682fc2548c126cf1d7c176890cb93c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

solves error `File system "/boot" is not on a GPT partition table`
---
 nixos/doc/manual/installation/installing.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index c5dac8a11a81..02893a754792 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -93,7 +93,7 @@
        For partitioning: <command>fdisk</command>.
 <screen>
 # fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
-> m      # <lineannotation>(ensure the first category listed is DOS (MBR), if not first use gparted to create an MSDOS partition table.)</lineannotation>
+> m      # <lineannotation>(ensure the first category listed is GPT, if not first use gparted to create a GPT partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
@@ -389,7 +389,7 @@ $ nix-env -i w3m</screen>
   <title>Commands for Installing NixOS on <filename>/dev/sda</filename></title>
 <screen>
 # fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
-> m      # <lineannotation>(ensure the first category listed is DOS (MBR), if not first use gparted to create an MSDOS partition table.)</lineannotation>
+> m      # <lineannotation>(ensure the first category listed is GPT, if not first use gparted to create a GPT partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
