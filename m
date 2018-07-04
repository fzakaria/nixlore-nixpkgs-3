From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't change config to reflect new boot device
Date: Wed, 04 Jul 2018 07:02:53 +0000
Message-ID: <12789.c402383545@nixpkgs.nixlore.dev>
In-Reply-To: <12789@nixpkgs.nixlore.dev>
References: <12789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12789#issuecomment-402383545
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up. So. The interesting part here is that we have two paths of updating the boot loader:

nixos-rebuild switch
nixos-rebuild boot

The second one will not activate the new config, but obviously it will use the new configuration to determine how to update the boot loader. If updated boot configuration requires other things to be active for grub to be able to update its config then `boot` will fail.

OTOH there is some sync code in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L49 that implies that it's a good idea to update the bootloader before activating the configuration in case anything goes wrong. OTOH - not updating the boot loader could be the right answer in this case, too - because after a hang + a forced restart you would fall back to the previous configuration ... right?

From a mechanical perspective we could:

* leave the behaviour for `boot` as is
* move updating the boot loader for `switch` to after the activation scripts or even after systemd and unit updates.

I'd be happy to prepare a PR for this if we get a common understanding and consensus.
