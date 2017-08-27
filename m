From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packages broken by enableSeparateDocOutput
Date: Sun, 27 Aug 2017 16:10:20 +0000
Message-ID: <27982.c325207843@nixpkgs.nixlore.dev>
In-Reply-To: <27982@nixpkgs.nixlore.dev>
References: <27982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27982#issuecomment-325207843
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I literally just built a NixOS generation from the master git repo and get no issues with XMonad:
```bash
λ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre113137.1eb48d3b08"
λ cd $(dirname $(readlink -e $(type -p xmonad)))
λ pwd -P
/nix/store/jkclkf008gjdpb39lvxjl94dpcilibx9-xmonad-with-packages/bin
λ readlink ../share/man
/nix/store/b5c4blvs832jyjx383vf45xmgyn7shlp-ghc-8.0.2-with-packages/share/man
λ ls -la ../share/man
lrwxrwxrwx 77 root 31 Dec  1969 ../share/man -> /nix/store/b5c4blvs832jyjx383vf45xmgyn7shlp-ghc-8.0.2-with-packages/share/man
λ ls -la ../share/man/
dr-xr-xr-x - root 31 Dec  1969 man1
```
XMonad is part of my `configuration.nix`:
```nix
  services.xserver.windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
    extraPackages = with pkgs.haskellPackages; haskellPackages: [ xmobar ];
  };
```
