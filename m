From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Mon, 03 Apr 2017 21:06:25 +0000
Message-ID: <24556.c291274008@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291274008
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it's set correctly. I set my host ID on Arch by [writing the host ID into the initramfs](https://ramsdenj.com/2016/06/23/arch-linux-on-zfs-part-2-installation.html#first-tasks). 

I also don't have any problems when I go from an arch machine to an arch machine. I have multiple installs of arch on my system that I used the same pool on with no problems. 

I also made sure that I was using the same hostid on NixOS and Arch. 

Part of the reason I think it's a problem with how Nix is finishing with the pool is when I go from Arch -> Nix there is no issue on boot, but there is going in the other direction. 

The only way I can fix the problem after going from NixOS to Arch is to rebuild my initramfs on Arch again with  ```mkinitcpio -p linux```, until then every time I reboot there will be an issue. I'm running root on ZFS on both systems.
