From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Test the ability for config to depend on options for compatibility
Date: Tue, 17 Mar 2020 19:28:49 +0000
Message-ID: <82802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82802
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Prepare for a decentralized future with flakes, where modules will need to adapt to their neighbors, about which those modules can not make too many assumptions. Supporting two releases of NixOS may be impossible at times for flakes if they can't read the `options` variable.

Additionally, this provides a partial solutions to the expression problem as applied to separately distributed modules.
```
Feature interactions: where to get the code?

               Core features     Feature A

Core features  nixpkgs/nixos     Flake A

Feature B      Flake B           ???
```
Without this feature, `???` will always have to be a separate module that users have to turn on manually to make the interaction between `Feature A` and `Feature B` not break.

With this feature, `???` can be packaged by either `Flake A` or `Flake B`, ensuring that the interaction between the features is always dealt with.

###### Things done

- [x] Used this in a real-life separately distributed NixOS module
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82802
base-commit: 5241e5a193f009bc8b1235904a8bc15cbe0e2c00
