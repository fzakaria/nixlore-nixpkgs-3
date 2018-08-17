From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: add pkg-config aliases
Date: Fri, 17 Aug 2018 12:55:26 +0000
Message-ID: <45257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45257
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Openblas provides implementations for various standards. To be able to assume the place of `cblas` for example in the eyes of a program using pkg-config, it needs to provide a `.pc` file telling pkg-config that it is `cblas`. Concretely, sage needs these pc files. I included this in sage but now I think this is not really sage specific.

The current implementation adds those pc-files as independent packages that always assume openblasCompat. That is not ideal. Other implementations I could think of:

- add `openblasCompat-cblas-pc` and `openblas-cblas-pc` speperately (ugly)
- add the pc as a dependency of `openblas`. This would always include them and be the easiest option. Not sure if that could break something.
- add the pc as a wrapper around openblas that can optionally be enabled (no rebuild of openblas necessary)

What do you think @ttuegel?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45257
base-commit: 573f52451a823ee086b9b70f3e554ca54ca5ca62
