From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exfat is marked as broken
Date: Wed, 23 Jan 2019 23:46:58 +0000
Message-ID: <53678.c457011241@nixpkgs.nixlore.dev>
In-Reply-To: <53678@nixpkgs.nixlore.dev>
References: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678#issuecomment-457011241
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I'm still seeing the same issue. Am I forgetting something obvious?

```
> nix-channel --update
unpacking channels...
> nix-channel --list
home-manager https://github.com/rycee/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
> nixos-rebuild switch
building Nix...
building the system configuration...
error: Package ‘exfat-nofuse-2018-04-16-4.19.13’ in /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/os-specific/linux/exfat/default.nix:31 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

In my configuration.nix, I have `boot.extraModulePackages = [ config.boot.kernelPackages.exfat-nofuse ];`
