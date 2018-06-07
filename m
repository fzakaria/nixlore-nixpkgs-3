From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pxelinux doesn't support UEFI
Date: Thu, 07 Jun 2018 09:05:43 +0000
Message-ID: <41403.c395348633@nixpkgs.nixlore.dev>
In-Reply-To: <41403@nixpkgs.nixlore.dev>
References: <41403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41403#issuecomment-395348633
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The http support seemed to worked just fine in my case. I did serve  the iPXE UEFI loader via tftp, the kernel image and the initrd via http (initrd is too big to load trouble-free via tftp). The iPXE loader pulled bzImage and initrd via http and began booting the kernel. The kernel then failed to mount the ramdisk for some reason I do not understand.
I solved the problem by setting 'Legacy mode' in the firmware (Supermicro) and booting everything in classical BIOS/PXE mode (no UEFI components involved). I can try to reproduce the problem and send you some screenshots if that helps. 
My vague guess is that the NixOS netboot image needs some modifications to be UEFI capable. 

I just wanted to raise awareness that there are potential problems with UEFI-PXE down the road.
