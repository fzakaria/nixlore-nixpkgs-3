From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] NixOS 18.03 install instructions: fdisk -> gdisk
Date: Wed, 22 Aug 2018 20:02:29 +0000
Message-ID: <45478.patch.52c06a7c9529@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/52c06a7c9529593e1ad0ceab0d56d9281e513b8e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can actually confirm this as working for me now.
---
 nixos/doc/manual/installation/installing.xml | 40 ++++++++------------
 1 file changed, 15 insertions(+), 25 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 02893a754792..2d5c20e5cc3a 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -90,36 +90,31 @@
     <itemizedlist>
      <listitem>
       <para>
-       For partitioning: <command>fdisk</command>.
+       For partitioning: <command>gdisk</command>.
 <screen>
-# fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
-> m      # <lineannotation>(ensure the first category listed is GPT, if not first use gparted to create a GPT partition table.)</lineannotation>
+# gdisk /dev/sda # <lineannotation>(or whatever device you want to install on. confirm GPT is present, if not open gparted -> Partition -> New -> create GPT partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +2G    # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
-> y      # <lineannotation>(optionally confirm removing signature, if you get a warning about it.)</lineannotation>
-> t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> ef     # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
+> ef00   # <lineannotation>(partition as 'EFI System')</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 2      # <lineannotation>(make it a partition number 2)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
+>        # <lineannotation>(confirm formatting as linux partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
->        # <lineannotation>(confirm default partition number 1)</lineannotation>
+> 1      # <lineannotation>(make it a partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
-> a      # <lineannotation>(make the partition bootable)</lineannotation>
-> 1      # <lineannotation>(for the root partition)</lineannotation>
+>        # <lineannotation>(confirm formatting as linux partition)</lineannotation>
 > x      # <lineannotation>(enter expert mode)</lineannotation>
 > f      # <lineannotation>(fix up the partition ordering)</lineannotation>
-> r      # <lineannotation>(exit expert mode)</lineannotation>
+> m      # <lineannotation>(exit expert mode)</lineannotation>
 > w      # <lineannotation>(write the partition table to disk and exit)</lineannotation>
+> y      # <lineannotation>(confirm creating partitions)</lineannotation>
       </para>
      </listitem>
      <listitem>
@@ -388,34 +383,29 @@ $ nix-env -i w3m</screen>
  <example xml:id='ex-install-sequence'>
   <title>Commands for Installing NixOS on <filename>/dev/sda</filename></title>
 <screen>
-# fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
-> m      # <lineannotation>(ensure the first category listed is GPT, if not first use gparted to create a GPT partition table.)</lineannotation>
+# gdisk /dev/sda # <lineannotation>(or whatever device you want to install on. confirm GPT is present, if not open gparted -> Partition -> New -> create GPT partition table.)</lineannotation>
 -- for UEFI systems only
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +2G    # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
-> y      # <lineannotation>(optionally confirm removing signature, if you get a warning about it.)</lineannotation>
-> t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> ef     # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
+> ef00   # <lineannotation>(partition as 'EFI System')</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 2      # <lineannotation>(make it a partition number 2)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
+>        # <lineannotation>(confirm formatting as linux partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
->        # <lineannotation>(accept default partition type primary)</lineannotation>
->        # <lineannotation>(confirm default partition number 1)</lineannotation>
+> 1      # <lineannotation>(make it a partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
-> a      # <lineannotation>(make the partition bootable)</lineannotation>
-> 1      # <lineannotation>(for the root partition)</lineannotation>
+>        # <lineannotation>(confirm formatting as linux partition)</lineannotation>
 > x      # <lineannotation>(enter expert mode)</lineannotation>
 > f      # <lineannotation>(fix up the partition ordering)</lineannotation>
-> r      # <lineannotation>(exit expert mode)</lineannotation>
+> m      # <lineannotation>(exit expert mode)</lineannotation>
 > w      # <lineannotation>(write the partition table to disk and exit)</lineannotation>
+> y      # <lineannotation>(confirm creating partitions)</lineannotation>
 # mkfs.ext4 -L nixos /dev/sda1
 # mkswap -L swap /dev/sda2
 # swapon /dev/sda2
