From: "Tycho Grouwstra" <tychogrouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] NixOS 18.03 install instructions: bigger boot partition to prevent #34508
Date: Wed, 22 Aug 2018 20:02:26 +0000
Message-ID: <45478.patch.6ae2773c6155@nixpkgs.nixlore.dev>
In-Reply-To: <45478@nixpkgs.nixlore.dev>
References: <45478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45478/commits/6ae2773c6155d297f248230bdc92d730b1fbe5d1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index f3cbe1879720..3559fcc0aa52 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -98,10 +98,10 @@
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
-> +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
-> y      # <lineannotation>(optionally confirm removing vfat signature, if you get a warning about it.)</lineannotation>
+> +2G    # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
+> y      # <lineannotation>(optionally confirm removing signature, if you get a warning about it.)</lineannotation>
 > t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> ef      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
+> ef     # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
@@ -110,7 +110,7 @@
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
-> 1      # <lineannotation>(make it a partition number 1)</lineannotation>
+>        # <lineannotation>(confirm default partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
 > a      # <lineannotation>(make the partition bootable)</lineannotation>
@@ -393,10 +393,10 @@ $ nix-env -i w3m</screen>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
-> +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
-> y      # <lineannotation>(optionally confirm removing vfat signature, if you get a warning about it.)</lineannotation>
+> +2G    # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
+> y      # <lineannotation>(optionally confirm removing signature, if you get a warning about it.)</lineannotation>
 > t      # <lineannotation>(change the partition type of the boot partition ...)</lineannotation>
-> ef      # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
+> ef     # <lineannotation>(... to 'UEFI System'. sometimes instead uses hex code 1 instead.)</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
@@ -405,7 +405,7 @@ $ nix-env -i w3m</screen>
 > +8G    # <lineannotation>(the size of the swap partition)</lineannotation>
 > n      # <lineannotation>(create a new partition for /)</lineannotation>
 >        # <lineannotation>(accept default partition type primary)</lineannotation>
-> 1      # <lineannotation>(make it a partition number 1)</lineannotation>
+>        # <lineannotation>(confirm default partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
 > a      # <lineannotation>(make the partition bootable)</lineannotation>
