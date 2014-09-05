From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub 2 regression: nixos-rebuild switch fails to install grub (with zfs) on lvm device/s
Date: Fri, 05 Sep 2014 02:07:34 +0000
Message-ID: <3966.c54573570@nixpkgs.nixlore.dev>
In-Reply-To: <3966@nixpkgs.nixlore.dev>
References: <3966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3966#issuecomment-54573570
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah using absolute paths works fine. From what I read in nixpkgs it makes sense that the relative path wouldn't work (unless running nixos-rebuild from /dev/disk/by-id/ ?), but it was being masked by the [install script for grub not reinstalling grub when devices change](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L367). Assuming that I either changed the configuration file at some point, or ran nixos-rebuild from /dev/disk/by-id/ at least once. Sadly I did this before I started git tracking my configuration files. 

Thanks. :)
