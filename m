From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package not registering with ghc when installed using nix-env
Date: Wed, 10 Jun 2015 19:49:08 +0000
Message-ID: <8278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8278
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Ubuntu with nix package manager in it.
    $ nix-env --version
    nix-env (Nix) 1.8

I try to install an haskell package:

```
$ { ~ }-> nix-env -i -A nixpkgs.haskellPackages.xmonad-contrib
replacing old ‘haskell-xmonad-contrib-0.11.4’
installing ‘haskell-xmonad-contrib-0.11.4’
building path(s) ‘/nix/store/fxfibqmw7s3aqhgl05cb3w3l0b29mi00-user-environment’
created 440 symlinks in user environment
```

But when I try to see if it's registered with `ghc` I don't get anything:

```
$ ghc-pkg list | grep xmonad*
```

I get nothing from the above command. The output of `ghc-pkg list` is in the following [gist](https://gist.github.com/psibi/52f3d5b2a7d8d1c56a31). So, why isn't the haskell package registered with ghc after it is installed ?

More information:

```
$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 7.10.1
$ which ghc
/home/sibi/.nix-profile/bin/ghc
```

Let me know if any other information is needed. Am I missing something obvious or is it a bug ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8278
