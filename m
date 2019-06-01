From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filezilla: add wrapper to set necessary FZ_DATADIR
Date: Sat, 01 Jun 2019 03:05:31 +0000
Message-ID: <62340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62340
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Filezilla fails to start currently, with the following message being
shown in a lone dialog before the program exits:

> Could not find the resource files for FileZilla, closing FileZilla.
> You can set the data directory of FileZilla using the '--datadir
> <custompath>' commandline option or by setting the FZ_DATADIR
> environment variable.

This commit adds a wrapper for the filezilla binary to set the
environment variable to the package root, which fixes the issue.

This commit also sets enableParallelBuilding = true.  It greatly
reduces build time, and the build isn't deterministic anyway.

(This affects master, but I would also like to request that this change be pushed to release-19.03, since Filezilla is also broken there.  How can I go about doing that?  Thanks.)

CC maintainer @pSub.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/sw1qk0z4k7lzlmv5lcc1gkmnqyzkax2z-filezilla-3.31.0      194782168`
    `/nix/store/a3kvy3cp6ylhlhiwq4algf03h96dgh06-filezilla-3.31.0      194782688`
- [X] Assured whether relevant documentation is up to date
  - _No documentation found in doc/._
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62340
base-commit: 8b2b0f74137507a77103e829be628976bfef58e8
