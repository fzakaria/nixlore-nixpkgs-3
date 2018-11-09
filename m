From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: share initrd artifacts between generations
Date: Fri, 09 Nov 2018 05:02:53 +0000
Message-ID: <49982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49982
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently, any change to the initial ramdisk creates a completely new initial ramdisks with all specified parts. For systems with /boot on their own partition, space for those images is limited and will require purging configurations once exceeded. Often enough, however, there is limited change in the contents of this ramdisk between different generations.
I suggest sharing identical artifacts in the initial ramdisk between generations by separating them into their own segments and letting GRUB2 concatenate them together as required.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49982
