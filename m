From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rPackages.rzmq: add pkgs.pkgconfig and patchShebangs configure
Date: Mon, 09 Mar 2020 05:26:11 +0000
Message-ID: <82127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82127
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I was building the R package rzmq on the nixos-unstable channel in NixOS, commit hash NixOS/nixpkgs@82b54d490663b6d87b7b34b9cfc0985df8b49c7d.

I was building into a nix-shell environment.

The build was failing with
```
building '/nix/store/kl3v68zrilcm4k590q71mwvibp7grmbq-r-rzmq-0.9.6.drv'...
unpacking sources
unpacking source archive /nix/store/41ap5wvzpkl4dx7qa9z32i55lr6zz6wi-rzmq_0.9.6.tar.gz
source root is rzmq
setting SOURCE_DATE_EPOCH to timestamp 1551477009 of file rzmq/MD5
patching sources
configuring
building
running tests
installing
* installing *source* package 'rzmq' ...
** package 'rzmq' successfully unpacked and MD5 sums checked
** using staged installation
sh: ./configure: not found
Warning in system(cmd) : error in running command
ERROR: configuration failed for package 'rzmq'
* removing '/nix/store/f61pjsk2pq706zawq7hnmkgnr5w8q3vq-r-rzmq-0.9.6/library/rzmq'
builder for '/nix/store/kl3v68zrilcm4k590q71mwvibp7grmbq-r-rzmq-0.9.6.drv' failed with exit code 1
```
Making the changes in this PR successfully built rPackages.rzmq.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82127
base-commit: c4455d55d8ab346b58594a19e9b54bd5b8bb0ceb
