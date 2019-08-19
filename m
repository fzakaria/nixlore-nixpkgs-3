From: "Huddo121" <Huddo121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: add bs-platform
Date: Mon, 19 Aug 2019 12:45:36 +0000
Message-ID: <66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66914
X-GitHub-Login: Huddo121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`bs-platform` contains some CLI tools for getting started writing ReasonML. I've made this change by blindly following the instructions [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/node.section.md). I've been able to test the executables by running `nix-build -A nodePackages.bs-platform` and then trying them out in the `result` symlink, but I haven't been able to run something like `nix-shell -I mynixpkgsdir -p nodePackages.bs-platform`, shouldn't that work?

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @ No owners listed in CODEOWNERS 🤷‍♂

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66914
base-commit: e1dc295c4db895f2efc3c325dd6628e48f9185c5
