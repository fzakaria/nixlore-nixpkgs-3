From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] [WIP] environment.etc: loaOf -> attrsOf
Date: Sun, 25 Aug 2019 18:40:32 +0000
Message-ID: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Having `environment.etc` set using a list makes it very hard to override with `mkForce`
see: https://logs.nix.samueldr.com/nixos/2019-08-25#2523375;

###### Things done
Changed the type of `environment.etc` to `attrsOf` and changed every instance of it being set with a list in nixos

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @aanderse @cleverca22 

I'm sure there are a lot of mistakes in what I've done, especially with `mapAttrs'`. Is there any way to go about checking this automatically?
Also I expect my commit names aren't very good or maybe they should be squashed, I'm happy to rebase if someone suggests something better

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67458
base-commit: 86f31274eb5e26cdb9f062ac7cbf06514ead1491
