From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.unicorn: redesign to become a wrapper package around unicorn-emu
Date: Wed, 01 Jan 2020 01:57:36 +0000
Message-ID: <76762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76762
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently the python package is totally separate from the `unicorn-emu` package ending up performing almost the same compilation, while actually the "bindings" are really just a subdirectory of the main `unicorn` source. Re-using the compilation result will allow us to keep the two in sync and should allow more flexibility in creating overridden versions (which I'll have to do when I add unicorn support to the `aflplusplus` package in #76645).

At the same time I've fixed & enabled `unicorn-emu` on darwin.

Only reverse dependency rebuilds that fail seem already broken.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bennofs @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76762
base-commit: a82f07cecfdd973bbd83b794440a4f8e64ea1048
