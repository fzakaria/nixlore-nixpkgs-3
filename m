From: "unquietwiki" <unquietwiki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keep LVM Cache configuration persistent between reboots
Date: Wed, 17 Jul 2019 02:37:35 +0000
Message-ID: <34951.c512077511@nixpkgs.nixlore.dev>
In-Reply-To: <34951@nixpkgs.nixlore.dev>
References: <34951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34951#issuecomment-512077511
X-GitHub-Login: unquietwiki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue after a Proxmox 6.0 / Debian 10 upgrade. I haven't used NixOS, so here's what might work...

1. Edit **/etc/initramfs-tools/modules** ; or whatever is the correct file for NixOS; to have the following modules...

> dm-cache
> dm-cache-smq
> dm-raid
> dm-bufio

2. Install https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/misc/thin-provisioning-tools
3. http://manpages.ubuntu.com/manpages/cosmic/man8/live-update-initramfs.8.html -> not sure if NixOS has **update-initramfs** on it, but it's a standard tool for recreating a Linux initramfs/initrd for boot-up purposes.
