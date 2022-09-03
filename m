From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Sat, 03 Sep 2022 22:48:07 +0000
Message-ID: <59219.c1236209304@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-1236209304
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this with a recent unstable and it's quite annoying. The main reason is I feel kind of lucky I stumbled onto this issue and could have easily spent quite a long time resolving this.

> I think this can be closed between https://github.com/NixOS/nixpkgs/pull/151082 and https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-774711048, right?

Well if https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-774711048 is just a workaround I'd say no.

As for https://github.com/NixOS/nixpkgs/pull/151082 neither of these options work, but perhaps I'm trying to use it wrong:
```
virtualisation.vmVariant.memorySize = 4906;
virtualisation.qemu-vm.memorySize = 4906;
virtualisation.qemu.memorySize = 4906;
```
So I'd say it shouldn't be closed yet.

Edit: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-774711048 also doesn't work in a flake:

error: cannot look up '<nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>' in pure evaluation mode (use '--impure' to override)
