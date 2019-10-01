From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add lib.kernel
Date: Tue, 01 Oct 2019 07:30:05 +0000
Message-ID: <70157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70157
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I would like to improve the kernel configuration system, https://github.com/NixOS/nixpkgs/pull/69013 looks blocked so I extracted what I believed is less controversial here.
I would like afterwards to get rid  of the string format
```
extraConfig=''
OPENVSWITCH ?y
''
```
in favor of the more powerful `structuredExtraConfig` that is not documented (and thus not used) because it is presently too hard to use:
- you either have to import lib/kernel.nix yourself
- or understand or how the `kernelItem` submodule

Merging this will help move forward with https://github.com/NixOS/nixpkgs/issues/69014

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70157
base-commit: 6b11080f9f88c9cc3d0037fe73720bc434e93542
