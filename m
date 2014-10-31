From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GhcMod not working with haskell-ghc-mod-ghc7.8.3-5.1.1.0-shared
Date: Fri, 31 Oct 2014 10:36:02 +0000
Message-ID: <4749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4749
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully installed ghc-mod from nixpkgs (unstable channel):

```
@nixos ~ > nix-env -iA nixpkgs.haskellPackages.ghcMod
installing `haskell-ghc-mod-ghc7.8.3-5.1.1.0-shared'
building path(s) `/nix/store/pjb6dcvk6vxjmxxa8s6qfam5480rmjy5-user-environment'
created 4437 symlinks in user environment

nixos ~ > nix-env -q haskell-ghc-mod-ghc7.8.3
haskell-ghc-mod-ghc7.8.3-5.1.1.0-shared
```

But then whenever I try it I have got:

```
@nixos ~ > ghc-mod      
ghc-mod: unknown command: `-g'
```

Here is the output within emacs:

```
Version: all versions must be the same.
      ghc.el version v5.1.1.0
     ghc-mod: unknown command: `-g'
    ghc-modi version 5.1.1.0 compiled by GHC 7.8.3
    The Glorious Glasgow Haskell Compilation System, version 7.8.3

Environment variables:
    PATH=/home/vagrant/bin:/var/setuid-wrappers:/home/vagrant/.nix-profile/bin:/home/vagrant/.nix-profile/sbin:/home/vagrant/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec
```

Thanks for your help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4749
