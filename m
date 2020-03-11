From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] PHP extensions as packages
Date: Wed, 11 Mar 2020 22:12:36 +0000
Message-ID: <82348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82348
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

So this is based on some work I've done a long time ago and based on things that @gustavderdrache use to customize PHP in Nix.

It seems to work quite well on top of #79377 by @Ma27 :)

So the goal here is to build the different native extensions as separate derivations and then use them to compose a PHP package.

##### Example: Our default install of php doesn't have bz2 support.

Then I build a PHP using the following command:
```bash
nix-build --expr 'with import ./. {}; php74.buildEnv { exts = pp: with pp.exts; [ bz2 ]; }'
```
It builds a bit and I get a result symlink back, then when I run `./result/bin/php -m` I can see `bz2` in the list of modules.

I've got most extensions to work with two notable exceptions:
 - readline
 - gettext

But I don't think that's a blocker for merging this. This still would provide new extensions for people needing some of the "native" extensions that we don't have enabled or even flags for without the need of compiling them themselves.

The next step would be to provide a minimal PHP to compose on top of and to use this minimal one to build our default php setup.

I've gone through *all* extensions for php 7.2, 7.3 and 7.4 and made sure that I have either made a comment or a build for each and everyone of the extensions in these three minor versions of php.

Some of the ones are oracle and other weird databases that we may have pecl's for anyways, so those I've left as comments for now. But they should be easy to move if needed.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [N/A] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82348
base-commit: 20ef86ed52f30ae3c6a6c51599c344bb3df3fedc
