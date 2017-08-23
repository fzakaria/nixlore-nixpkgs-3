From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -qaP inconsistency among xxxPackages on top-level
Date: Wed, 23 Aug 2017 11:13:11 +0000
Message-ID: <28502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28502
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the reason for haskellPackages in the [manual](https://nixos.org/nixpkgs/manual/#how-to-install-haskell-packages)

>The Haskell package set is not registered in the top-level namespace because it is huge.

Should it be consistency among all xxxPackages? Why `python` and `dotnet` are exceptions?

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs | grep -i python27Packages | wc -l
    1661

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs | grep -i python36Packages | wc -l
    1465

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs | grep -i dotnetPackages | wc -l
    55

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs | grep -i haskellPackages | wc -l
    0

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs | grep -i nodePackages | wc -l
    0

What is the threshold?

    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs -A nixos.nodePackages | wc -l
    79
    
    $ nix-env -qaP -I nixpkgs=/nix/nixpkgs -A nixos.haskellPackages | wc -l
    11937

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28502
