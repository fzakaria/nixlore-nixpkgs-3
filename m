From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation over serial via syslinux is unecessarily fiddly
Date: Wed, 03 Jun 2020 05:15:32 +0000
Message-ID: <58198.c637958381@nixpkgs.nixlore.dev>
In-Reply-To: <58198@nixpkgs.nixlore.dev>
References: <58198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58198#issuecomment-637958381
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The remaining step is step 2.

> Step 2: Enable kernel serial console by default, by adding console=tty0 console=ttyS0,115200 to all boot entries.

This is just a matter of copying the existing serial boot entry for GRUB ( https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/iso-image.nix#L325-L330 ) and adapting it to be a boot entry for syslinux: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/iso-image.nix#L120-L146

I'll do this when I have time to test it.
