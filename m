From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conan: fix pluginbase version requirement
Date: Sat, 23 Mar 2019 18:25:05 +0000
Message-ID: <58182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58182
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The version for pluginbase available in nixpkgs is 1.0.0, but conan [requires < 1.0.0](https://github.com/conan-io/conan/blob/d8b859a04697e5111b65c35d6e73853a53e0ab23/conans/requirements_server.txt#L3). This PR patches that requirement.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58182
base-commit: 44464523477c6f111f9f89794b3b7fcb730ce5c6
