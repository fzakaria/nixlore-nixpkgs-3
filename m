From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] Update openssh to 7.8p1, disable DSA host keys in client-side config
Date: Tue, 25 Sep 2018 09:04:31 +0000
Message-ID: <47312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47312
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See commit messages.
Release notes: https://www.openssh.com/txt/release-7.8

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've built all the flavors of openssh locally, but haven't yet run NixOS tests or fully tested the DSA-related bits.
TODOs:
- [ ] confirm that instructions in release notes are correct/work
- [x] figure out a story for DSA pubkeys, or decide to leave for another PR: taken care of in #31763 a year ago

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47312
base-commit: 61abf3bbd9154d6b25234a877272d158144709ff
