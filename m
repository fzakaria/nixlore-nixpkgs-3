From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Sat, 18 Jan 2020 16:03:35 +0000
Message-ID: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In #66528 we're working on an update of `glibc` to version [2.30](https://sourceware.org/ml/libc-alpha/2019-08/msg00029.html). One of the things changed is that the `<sys/ustat.h>`-header has been removed in [2.28](https://www.sourceware.org/ml/libc-alpha/2018-08/msg00003.html) which is used by `gcc5` and `gcc49`[1].

As both compiler versions are rather old, I figured that we might want to remove them from our package-set entirely. I decided to keep `gcc48` for now as it doesn't seem to break with a new glibc though.

I did the following things:

* Removed `gcc49` and `gcc5` packages
* Removed some old packages that aren't buildable anymore or marked as broken for some time
* Updated affected packages to a newer version to fix the build with a newer compiler
* Used `gcc6` for everything else  affected (as "least" possible compiler)

[1] https://hydra.nixos.org/build/110380178, https://hydra.nixos.org/build/110418478

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77985
base-commit: 9300e2038d15b1f9639e119e26d6f4b7e523d56f
