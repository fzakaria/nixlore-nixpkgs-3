From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Mon, 30 Nov 2015 08:30:56 +0000
Message-ID: <11276.c160553925@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-160553925
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing this issue on a SuperMicro SuperServer 5017R-WRF with Samsung 840 EVO SSDs, both a 250GB and a 500GB model. I'm running NixOS 15.09 and `ext4`. The same hardware runs Ubuntu 14.04 with no issues.

In my case, the controller resets the drive enough times that it ends up in UDMA/133 mode and appears to be stable, but I've only just managed to get `nixos-install` to finish, so I haven't taxed it much yet.

I added `libata.force=noncq` on the NixOS installer grub command line and got fewer errors than without that boot parameter, but still got them.

(BTW, I am not running luks in my configuration -- it's just straight `ext4`.)
