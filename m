From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Help needed] energyplus: init at 9.0.1
Date: Sat, 19 Jan 2019 09:32:17 +0000
Message-ID: <54307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54307
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add EnergyPlus https://energyplus.net/

This is work in progress, I opened this pull request already now so that I could perhaps get some help.

I can build the package like this:
```
nix-build '<nixpkgs>' -A energyplus
```
But when I try to run the compiled binary, I get:
```
$ result/energyplus
result/energyplus: symbol lookup error: /nix/store/vdj3wf599ry7ls6ghlh1mfss56vv31pm-energyplus/libenergyplusapi.so.9.0.1: undefined symbol: XXX
```
I have no idea what is this symbol `XXX`, why it's missing and how to make it available.. Any ideas how to fix this?

Here are the official build instructions: https://github.com/NREL/EnergyPlus/wiki/BuildingEnergyPlus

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
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54307
base-commit: aaff01ecbf993100a3704f843bfe27e0bc2ce0c3
