From: "Steven R. Loomis" <srl295@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update installation partitioner instructions
Date: Thu, 03 May 2018 19:01:18 +0000
Message-ID: <39942.patch.c52745a11ed9@nixpkgs.nixlore.dev>
In-Reply-To: <39942@nixpkgs.nixlore.dev>
References: <39942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39942/commits/c52745a11ed9ebdaf989a0a5a323c7a8585e1dac
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the instructions to match experience

- added:

```
> g      # <lineannotation>(create an empty GPT table)</lineannotation>
```

- Remove this line, because there's only one partition (so you aren't prompted for the partition number)

```
> 3      # <lineannotation>(... of the boot partition ...)</lineannotation>
```

- for GPT partitions, the bootable option is under `x` (expert mode). I updated the commands to x-A-1 for bootable.
---
 nixos/doc/manual/installation/installing.xml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 4e1fde662d6e..7d834e1208d6 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -92,12 +92,12 @@
 <screen>
 # fdisk /dev/sda # <lineannotation>(or whatever device you want to install on)</lineannotation>
 -- for UEFI systems only
+> g      # <lineannotation>(create an empty GPT table)</lineannotation>
 > n      # <lineannotation>(create a new partition for /boot)</lineannotation>
 > 3      # <lineannotation>(make it a partition number 3)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 > +512M  # <lineannotation>(the size of the UEFI boot partition)</lineannotation>
 > t      # <lineannotation>(change the partition type ...)</lineannotation>
-> 3      # <lineannotation>(... of the boot partition ...)</lineannotation>
 > 1      # <lineannotation>(... to 'UEFI System')</lineannotation>
 -- for BIOS or UEFI systems
 > n      # <lineannotation>(create a new partition for /swap)</lineannotation>
@@ -108,8 +108,9 @@
 > 1      # <lineannotation>(make it a partition number 1)</lineannotation>
 >        # <lineannotation>(press enter to accept the default)</lineannotation>
 >        # <lineannotation>(press enter to accept the default and use the rest of the remaining space)</lineannotation>
-> a      # <lineannotation>(make the partition bootable)</lineannotation>
 > x      # <lineannotation>(enter expert mode)</lineannotation>
+> A      # <lineannotation>(make the partition bootable)</lineannotation>
+> 1      # <lineannotation>(...partition one, the boot partition)</lineannotation>
 > f      # <lineannotation>(fix up the partition ordering)</lineannotation>
 > r      # <lineannotation>(exit expert mode)</lineannotation>
 > w      # <lineannotation>(write the partition table to disk and exit)</lineannotation></screen>
