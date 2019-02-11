From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vagrant: 2.2.0 -> 2.2.3
Date: Mon, 11 Feb 2019 23:28:36 +0000
Message-ID: <55596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Virtualbox 6.0 (from https://github.com/NixOS/nixpkgs/pull/53120) requires at least vagrant 2.2.1, and the other parts of the [changelog](https://github.com/hashicorp/vagrant/blob/master/CHANGELOG.md) don't look too bad either.

I had to regenerate `unofficial-installation-nowarn.patch`, as the lines afterwards changed, and the patch didn't apply cleanly anymore.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @globin @ryanfitzsimon @mat8913 @calbrecht

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55596
base-commit: a27de564b93ff7c09d99fc44297721d7b0409d63
