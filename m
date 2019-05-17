From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.pylint: 2.2.3 -> 2.3.1
Date: Fri, 17 May 2019 21:49:05 +0000
Message-ID: <61648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
pylint was broken for python3.5 an python3.6 as mentioned in #61646 

looks like bumping the version fixed some of their unit tests that were failing with 3.5-3.6 interpreters.

`nix-build -A python36Packages.pylint `
`nix-build -A python35Packages.pylint `
`nix-build -A python37Packages.pylint `
`nix-build -A pythonPackages.pylint `

now all work.
I only tested the pytest executable wrapper of build outputs, and it seems to work as expected.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Closure for python37Packages.pylint: 102.4M -> 103.3M (the others were broken)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61648
base-commit: 2439b3049b114f6ba25e8cd5353d83e322e45c2e
