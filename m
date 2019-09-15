From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Sun, 15 Sep 2019 00:08:10 +0000
Message-ID: <41069.c531523140@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-531523140
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that on the `nixpkgs-unstable` channel at `20.03pre192821.b425012fdf4`, Brian's installation problem is resolved.
```sh-session
$ nix-env -f '<nixpkgs>' -iA haskellPackages.pointfree haskellPackages.ghcid
installing 'pointfree-1.1.1.5'
installing 'ghcid-0.7.5'
$ 
```
I found this issue because I had a similar problem:
```sh-session
$ nix-env -f '<nixpkgs>' -iA haskellPackages.hindent haskellPackages.brittany
installing 'hindent-5.3.1'
installing 'brittany-0.12.0.0'
building '/nix/store/kcxahsm7wdw9slrz1lgsk1qxc86a7hrd-user-environment.drv'...
error: packages '/nix/store/r1is2997yll2mdfyjl8kmh4k5wvb7hjy-hindent-5.3.1/lib/links/libHShashable-1.2.7.0-DVIM6jhr9aVIFByzF7F0EB-ghc8.6.5.dylib' and '/nix/store/3d0y0c9wvxby0j7qm3l860czpyxdhs17-brittany-0.12.0.0/lib/links/libHShashable-1.2.7.0-DVIM6jhr9aVIFByzF7F0EB-ghc8.6.5.dylib' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/kcxahsm7wdw9slrz1lgsk1qxc86a7hrd-user-environment.drv' failed with exit code 1
error: build of '/nix/store/kcxahsm7wdw9slrz1lgsk1qxc86a7hrd-user-environment.drv' failed
```
I followed @andreabedini's suggestion and can get a shell with `hindent` and `brittany`:
```sh-session
$ nix-shell --packages 'haskell.lib.justStaticExecutables haskellPackages.hindent''haskell.lib.justStaticExecutables haskellPackages.brittany'
```
However, if using a shell, the following works as well:
```sh-session
$ nix-shell --packages haskellPackages.hindent haskellPackages.brittany
```
I found that `haskell.lib.justStaticExecutables` can be used without error in [an overlay](https://github.com/steshaw/shelly/blob/779cd02ddc441b4c44d4a5de1caf3aa526ebcb75/dotfiles/.config/nixpkgs/overlays/steshaw.nix#L187-L191):
```
    brittany = self.haskell.lib.justStaticExecutables self.haskellPackages.brittany;
    hindent = self.haskell.lib.justStaticExecutables self.haskellPackages.hindent;
```
I was wondering if it's possible to use `haskell.lib.justStaticExecutables` with `nix-env -i` to install into the user's profile?

I'd like to understand these problems better. @domenkozar, is there an issue for "multiple output splits of bin"? I found a few closed issues and pull requests. #43795 seems to be related.
