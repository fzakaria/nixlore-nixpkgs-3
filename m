From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Wed, 03 Apr 2019 04:24:18 +0000
Message-ID: <58634.c479334036@nixpkgs.nixlore.dev>
In-Reply-To: <58634@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#issuecomment-479334036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Some screenshots on my NixOS unstable system, obtained after building a package and running the binary in `result/bin/`. I needs polishing, but it seems to work for me.
> 
> I also test deepin in a virtual machine with a configuration similar to https://gist.github.com/romildo/52e5136c544de5ac0abf36d75be9533d
> 
> ```
> $ nixos-rebuild build-vm --show-trace --option sandbox true -I nixpkgs=/alt/nixpkgs -I nixos-config=/alt/nixos/configuration.deepin.nix 2>&1 | tee /var/tmp/nixos-rebuild-vm.log
> 
> $ QEMU_OPTS="-m 1G,slots=3,maxmem=4G" result/bin/run-nixos-vm
> ```

Ahh, these do execute within a vm :+1: 

> `deepin-menu` has a dbus service that has to be enabled in order for the menu of `deepin-terminal` to work.

Yep, I'm seeing that error without it.
Wish we could declare dependency on certain dbus services within nix.
