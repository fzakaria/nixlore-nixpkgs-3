From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: failure building hoogle env
Date: Fri, 25 Oct 2019 10:33:09 +0000
Message-ID: <71900.c546300365@nixpkgs.nixlore.dev>
In-Reply-To: <71900@nixpkgs.nixlore.dev>
References: <71900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71900#issuecomment-546300365
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@v217 I don't think that could be the entire expression, since `shh` is marked broken in 19.09:
```console
$ cd /some/path/to/nixpkgs
$ git checkout release-19.09
$ git pull
...
$ nix-build -E 'with import ./. {}; haskellPackages.ghcWithHoogle (haskellPackages: with haskellPackages; [ shh shh-extras Glob ghci-pretty ])'
error: Package ‘shh-0.7.0.5’ in /home/illabout/git/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:211203 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
However, if I try the same expression without `shh`, it appears to work:
```
$ nix-build -E 'with import <nixpkgs> {}; haskellPackages.ghcWithHoogle (haskellPackages: with haskellPackages; [ Glob ghci-pretty ])'
...
/nix/store/n3rp2irigv3z893na1b2m5xap15jj4ak-ghc-8.6.5-with-packages
```
This seems to indicate that this is not a Haskell problem, but instead possibly #29778, or some other problem.

Might want to expand your comment here with more information (so that people don't have to read through this issue to figure out that this is not actually a Haskell-related problem): https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-545950751
