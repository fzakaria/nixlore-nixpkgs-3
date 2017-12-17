From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nscd service broken on NixOS
Date: Sun, 17 Dec 2017 23:09:31 +0000
Message-ID: <32757.c352293542@nixpkgs.nixlore.dev>
In-Reply-To: <32757@nixpkgs.nixlore.dev>
References: <32757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32757#issuecomment-352293542
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this by building Nix VM (`nixos-rebuild build-vm -I nixos-config=configuration.nix`) with [this](https://gist.github.com/orivej/a8331d4028255f4d806101d0ff496ce8) configuration (but any may do), either from master or from release-17.09, both current and a month old, if I follow the following steps:
1. `nixos-rebuild build-vm`
2. `run-nixos-vm`
3. wait for display manager
4. close qemu window (it leaves VM disk `nixos.qcow2` in the current directory)
5. `run-nixos-vm`

However, if after step 3 I additionally do:

- Ctrl+Alt+F1
- Ctrl+Alt+Del
- wait for display manager

the issue no longer reproduces, no matter how many times I try (until I delete `nixos.qcow2`).
