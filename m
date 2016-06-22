From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: add meta.platforms
Date: Wed, 22 Jun 2016 08:57:50 +0000
Message-ID: <16417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16417
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #16068.
Hydra is not building php packages because they have no platform set.
This add a `meta.platforms` so php can have binary substitutes.
###### Extra Information

For some reason, the default `php` that is just an alias to `php56` is catched but not `php56`.

From `all-packages.nix`:

```
  php = php56;

  inherit (callPackages ../development/interpreters/php { })
    php55
    php56
    php70;
```

`nix-repl` session:

```
nix-repl> :l ./nixos/release-combined.nix
Added 3 variables.

nix-repl> nixpkgs.php
{ i686-linux = «derivation /nix/store/jnh3rdr9bxp0yi1kcsi9pcd2cga43njb-php-5.6.22.drv»; x86_64-linux = «derivation /nix/store/11bxnw1bkfmzjwrjhccr2g39bdy8xjaq-php-5.6.22.drv»; }

nix-repl> nixpkgs.php56
{ }
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16417
base-commit: f073df60d60444c30c49cb26d6b187a4100b41fe
