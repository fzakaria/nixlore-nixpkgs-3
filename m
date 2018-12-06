From: "bhpdt" <bhpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heaptrack: wrap GUI for QT plugins
Date: Thu, 06 Dec 2018 00:35:24 +0000
Message-ID: <51597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51597
X-GitHub-Login: bhpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `heaptrack_gui` program requires QT plugins. This works if it's included in
a full install, since QT will search the users' `$PATH` for plugins; however it
immediately crashes if run in a pure environment.

This wraps the program to find the given `qtbase` plugins directory without
requiring an impure installation.

Related: https://github.com/NixOS/nixpkgs/issues/9680

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51597
base-commit: 8942a3e00c678102e1412170e44b49aa885cd955
