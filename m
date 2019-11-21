From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yosys-withGui: New wrapper derivation with GUI runtime dependencies
Date: Thu, 21 Nov 2019 09:23:52 +0000
Message-ID: <73856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73856
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new package called 'yosys-withGui' that is
identical to yosys but wraps the bin/yosys script to setup runtime
dependencies needed for the "show" command i.e. to graphically
visualize a design.

I have consciously avoided changing the existing yosys derivation
because it takes a long time to build. The new derivation simply
copies yosys out of the Nix store and then hacks the wrapper in place.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @shell @thoughtpolice @emily

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73856
base-commit: 6cffb5072f9ad20d3ddaa54469d9b38f8720291c
