From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Deprecate --install-grub in favor of --install-bootloader for nixos-rebuild
Date: Tue, 16 Aug 2016 12:04:21 +0000
Message-ID: <17774.c240082215@nixpkgs.nixlore.dev>
In-Reply-To: <17774@nixpkgs.nixlore.dev>
References: <17774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17774#issuecomment-240082215
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we are at this, can we make it so that if `NIXOS_INSTALL_BOOTLOADER=0`, then the bootloader is _not_ installed?

Right now if `NIXOS_INSTALL_BOOTLOADER=0`, then this line: https://github.com/shlevy/nixpkgs/blob/b4954a8f3802ba545933905428a4288622f28294/nixos/modules/system/boot/loader/grub/install-grub.pl#L515 decides to install the bootloader if any of the other conditions is `true`. That should only be the right behavior if `NIXOS_INSTALL_BOOTLOADER` is empty?
