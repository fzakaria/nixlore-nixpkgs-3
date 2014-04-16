From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-fay haskell-fayBase
Date: Wed, 16 Apr 2014 18:07:50 +0000
Message-ID: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings, people. I'm trying to move all of my Haskell-related development to Nix and get the following both on NixOS and running nix on Arch Linux (providing a clean output of commands in a clean vm for purity, hehe):

```
[guest@nixvm:~]$ nix-channel --list

[guest@nixvm:~]$ nix-channel --add http://nixos.org/channels/nixpkgs-unstable

[guest@nixvm:~]$ nix-channel --update
downloading Nix expressions from `http://releases.nixos.org/nixpkgs/nixpkgs-14.04pre42122.e572b5c/nixexprs.tar.xz'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4247k  100 4247k    0     0   931k      0  0:00:04  0:00:04 --:--:--  931k
unpacking channels...
created 2 symlinks in user environment

[guest@nixvm:~]$ nix-env -iA nixpkgs.haskellPackages.fay
warning: name collision in input Nix expressions, skipping `/home/guest/.nix-defexpr/channels_root/nixpkgs'
installing `haskell-fay-ghc7.6.3-0.19.2'
building path(s) `/nix/store/a8qa3zflcslsvvjh35gf0ppc27q820h2-user-environment'
created 298 symlinks in user environment

[guest@nixvm:~]$ nix-env -iA nixpkgs.haskellPackages.fayBase
warning: name collision in input Nix expressions, skipping `/home/guest/.nix-defexpr/channels_root/nixpkgs'
installing `haskell-fay-base-ghc7.6.3-0.19.1.1'
building path(s) `/nix/store/zlq76i5vgmxi8wzhi16ai1hvv9swlj31-user-environment'
created 303 symlinks in user environment

[guest@nixvm:~]$ fay Test.hs 
fay: unable to find (existing) package's share dir: fay-base
tried: /nix/store/ic399x6sz939sgm9qxf03yln4psfrqrr-haskell-fay-ghc7.6.3-0.19.2/share/fay-base-0.19.1.1
/nix/store/ic399x6sz939sgm9qxf03yln4psfrqrr-haskell-fay-ghc7.6.3-0.19.2/share/fay-base-0.19.1.1/src

but none of them seem to have Haskell files in them.
If you are using a sandbox you need to specify the HASKELL_PACKAGE_SANDBOX environment variable or use --package-conf.
```

Am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2294
