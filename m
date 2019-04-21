From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Sun, 21 Apr 2019 19:57:59 +0000
Message-ID: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'd like us to have a fallback story for https://discourse.nixos.org hosting.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This whole thing is very much a WIP at the moment.

~I'm mainly opening this PR to get some help fixing the https://github.com/discourse/mini_racer/ build.~
~Build output: https://gist.github.com/adisbladis/a8f073f9a00b51eead6849dea299f236~
edit: `mini_racer` is fixed, thanks @ju1m

Things to do:
- [ ] `execjs` gem fails at runtime, cannot find suitable implementation
- [ ] Add missing nixos module options (database & redis)
- [ ] Make test do something more meaningful
- [ ] nodejs frontend stuffs
- [ ] ???
- [ ] Profit

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59981
base-commit: e0e5dca23576f1b62dd0f72d77fda077dea53fe3
