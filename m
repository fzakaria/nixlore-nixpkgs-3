From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-copy-closure problem was really a user nixos setup problem!
Date: Wed, 18 Mar 2015 22:30:48 +0000
Message-ID: <6879.c83209466@nixpkgs.nixlore.dev>
In-Reply-To: <6879@nixpkgs.nixlore.dev>
References: <6879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6879#issuecomment-83209466
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make sure you can run nix commands through ssh:
>     ssh tony@dagobah nix-env -h

Right, baby steps!

> If the above fails make sure you're sourcing .nix-profile/etc/profile.d/nix.sh in your shell init file (bashrc)

``` sh
# tony at lenovo in ~ [22:57:51]
$ ssh tony@dagobah nix-env -h
zsh:1: command not found: nix-env
```

Indeed, it fails.

> The problem might be related to the fact that the default shell is zsh (apparently).

Yes, I use zsh as my default shell.
It seems to be the reason indeed.

> zshrc is only used for interactive shells, and as such is not sourced before running remote commands
> through ssh non-interactively (as nix-copy-closure does).

I did not know that, thanks!

> Ahh I didn't see the zsh. @ardumont, simply source .nix-profile/etc/profile.d/nix.sh from ~/.zshenv.

I do not have such file as `~/.nix-profile/etc/profile.d/nix.sh` (I did not install nix, I use the one that comes along nixos, so nix 1.8).
There exists a file on my system though `/nix/store/ffig6yaggbh12dh9y5pnf1grf5lqyipz-nix-1.8/etc/profile.d/nix.sh`.

## 

After forcing a nix install on my dagobah box using nix-env:

``` sh
nix-env -i nix
```

The link `nix.sh` appears where it's supposed to (not sure this is the way though).

Also after adding a new file `~/.zshenv` file in my dagobah box with this content:

``` sh
[ -f ~/.nix-profile/etc/profile.d/nix.sh ] && . ~/.nix-profile/etc/profile.d/nix.sh
```

I have a new error which seems promising.

``` sh
# tony at lenovo in ~ [23:17:41]
$ ssh tony@dagobah nix-env --help
error: command ‘man nix-env’ failed: No such file or directory
```

## 

Trying out nix-copy-closure again, I got also another error:

``` sh
# tony at lenovo in ~ [23:23:56]
$ nix-copy-closure --to tony@dagobah /nix/store/d5vgamnf1hhqd8pz8xp9vnasj4kv7xz8-haskell-xmonad-ghc7.8.4-0.12-shared
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
unable to connect to ‘tony@dagobah’; falling back to old closure copying method
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
Died at /nix/store/vgs2asxq5ldha99s98jx6d4wldj9wdpv-nix-1.9pre4045_bd91064/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi/Nix/CopyClosure.pm line 100.
```

Thanks for your time guys.
