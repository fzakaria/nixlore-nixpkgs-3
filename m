From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell cassava package not loading in nix-shell
Date: Wed, 05 Feb 2020 15:34:52 +0000
Message-ID: <79283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79283
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After entering a nix-shell with `nix-shell -p haskellPackages.cassava` I cannot import `Data.Csv` inside of `ghci`.

**To Reproduce**
```
[cody@nixos:~]$ nix-shell -p haskellPackages.cassava

[nix-shell:~]$ ghci
GHCi, version 8.8.1: https://www.haskell.org/ghc/  :? for help
Prelude> import Data.Csv

<no location info>: error:
    Could not find module ‘Data.Csv’
    It is not a module in the current program, or in any known package.
Prelude> :q
Leaving GHCi.

[nix-shell:~]$ exit
exit

[cody@nixos:~]$ nix-info
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.2, channels(root): "nixos-20.03pre211190.a21c2fa3ea2", channels(cody): "home-manager", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
**Expected behavior**
Import cassava successfully.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.100, NixOS, 20.03pre211190.a21c2fa3ea2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - channels(cody): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: nixos.haskellPackages.cassava
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79283
