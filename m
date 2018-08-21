From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dotty: 0.8.0 -> 0.9.0
Date: Tue, 21 Aug 2018 08:21:02 +0000
Message-ID: <45423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45423
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/lampepfl/dotty/releases/tag/0.9.0-RC1

Notable Changes
- Support for implicit conversions on singleton types 
- The REPL now uses JLine3 under the hood which means support for Windows, better completions and multi-line editing
- Documentation support in the IDE
- Drop requirement that implicit functions must be non-empty
- Improved auto-completion in the REPL
- An experimental stream library built using quotes and splices
- A step toward tree inspection in macros
- Optimise applyOrElse for partial function literals
- Emit feature warnings for implicit conversions
- Optimise s and raw interpolators
- Support for compiler plugins

As well as many bug fixes and stability work

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45423
base-commit: 6864680cbb5931b1903e39ce4fc4e07d0505c915
