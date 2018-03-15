From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithPackages: Wrap haddock with GHC lib dir
Date: Thu, 15 Mar 2018 19:21:51 +0000
Message-ID: <37132.c373493661@nixpkgs.nixlore.dev>
In-Reply-To: <37132@nixpkgs.nixlore.dev>
References: <37132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37132#issuecomment-373493661
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I tested, inspired by @mrkkrp
```
~/nixpkgs nixos-unstable
❯ nix-shell -p "pkgs.haskellPackages.ghcWithPackages (pkgs: with pkgs; [ lens ])" --run 'haddock --optghc -package --optghc lens; echo $?'
<command line>: cannot satisfy -package lens
    (use -v for more information)
1

❯ git checkout haddock-wrapped

~/nixpkgs haddock-wrapped
❯ nix-shell -p "pkgs.haskellPackages.ghcWithPackages (pkgs: with pkgs; [ lens ])" --run 'haddock --optghc -package --optghc lens; echo $?'
0
```
