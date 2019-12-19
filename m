From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platformio: 4.0.3 -> 4.1.0
Date: Thu, 19 Dec 2019 01:12:57 +0000
Message-ID: <75913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75913
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade PlatformIO package to latest release.

Only tested `pio run` and `pio --version` briefly on an existing project I started with platformio v4.0.3.  Will start a new project this week to test more subcommands.  CC'd others in case they want to test something of particular interest.

- Install marshmallow 2.20.5 with internal package.
  PlatformIO is working on upgrading to marshmallow 3.x.
  Nixpkgs only supplies marshmallow 3.x.
- Ignore tests/commands/test_check.py because it depends on internet access.
- Add missing python dependencies for PlatformIO.
- Fix schema tests by letting Nix download the SPDX license file.
- Update patch for python search path.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mogorman @makefu @peterhoeg @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75913
base-commit: 04cc65db619b1705c0e218972ffb04b84ba1b9c9
