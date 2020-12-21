From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfreePredicate steam not working
Date: Mon, 21 Dec 2020 16:33:02 +0000
Message-ID: <55678.c749064172@nixpkgs.nixlore.dev>
In-Reply-To: <55678@nixpkgs.nixlore.dev>
References: <55678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55678#issuecomment-749064172
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c i'm on nixos stable and can still reproduce the issue. is there a fix in unstable that can be backported?

There is no fix, it always just worked for me whenever I tried to reproduce this…

>
>my config.:
>
>nixpkgs.config.allowUnfreePredicate = (pkg: let pkgname = (builtins.parseDrvName pkg.name or pkg.pname).name; in (pkgname == "steam" || pkgs.lib.hasPrefix "steam-" pkgname));
>
>programs.steam.enable = true;
>hardware.steam-hardware.enable = true;

Soooooo:

```
{pkgs, config, ...}: {

boot.isContainer = true;

nixpkgs.config.allowUnfreePredicate = (pkg: let pkgname = (builtins.parseDrvName pkg.name or pkg.pname).name; in (pkgname == "steam" || pkgs.lib.hasPrefix "steam-" pkgname));

programs.steam.enable = true;
hardware.steam-hardware.enable = true;

}
```

```sh
nix-instantiate /home/repos/nixpkgs-whatever/nixos -I nixos-config=/tmp/steam-davidak.nix
```

```
/nix/store/inyq2x16fb1d7gyljp1kh6gwk4v230hf-nixos-system-nixos-20.09pre-git.drv
/nix/store/drnanhn71dc5is2p9cpflhfcr3p3j9ni-nixos-vm.drv
/nix/store/d2gb9sb0qr0lsw1hx4d05m5k63hzqbvd-nixos-vm.drv
```

`release-20.03` lacks `programs.steam`, `master` evaluates fine and of course reports `21.03pre`, I have no idea how to valuate from a checkout to get non-pre version ticker.

`release-20.09`, `nixos-20.09-small`, `nixos-20.09` — they all just work.

Maybe try the same kind of evaluation from under a fresh user account?
