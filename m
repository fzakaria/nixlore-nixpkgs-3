From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option hardware.amdHybridGraphics.disable does not work
Date: Tue, 22 Nov 2016 09:16:26 +0000
Message-ID: <19775.c262187124@nixpkgs.nixlore.dev>
In-Reply-To: <19775@nixpkgs.nixlore.dev>
References: <19775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19775#issuecomment-262187124
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which bootloader do you use, and do you have any other stuff in place to mess with the graphics configuration? I believe that the hybrid graphics not working with GRUB is a known issue which is due to GRUB not doing the EFI boot quite right (using `linux` rather than `linuxefi`), at least on Debian. I haven't understood the full details, but it's something to do with the EFI placing the graphics ROM somewhere in memory and GRUB's `linux` command not handling that right/destroying the mapping or something. I'm not sure what the state is on NixOS, as I'm using systemd-boot. The only way I could get it to boot at all from GRUB was to switch to the integrated graphics before actually loading the kernel, in GRUB itself. https://wiki.archlinux.org/index.php/MacBookPro8,1/8,2/8,3_(2011) has an example of the commands, of course they'd be installed differently on NixOS.
