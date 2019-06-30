From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foswiki: drop package & httpd subservice
Date: Sun, 30 Jun 2019 11:57:53 +0000
Message-ID: <63949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `foswiki` package is badly out of date and it is time to deprecate `httpd.extraSubservices` in favor of real modules. Since this package is so badly out of date no one should be using it so it is acceptable to simply drop the package/subservice instead of replacing it with a module. That being said... if anyone is motivated enough to create a `foswiki` module I'm sure that would be welcome.

For prior work on the topic of deprecating `httpd.extraSubservices` see:
- https://github.com/NixOS/nixpkgs/pull/57752
- https://github.com/NixOS/nixpkgs/pull/62175
- https://github.com/NixOS/nixpkgs/pull/62748
- https://github.com/NixOS/nixpkgs/pull/63100
- https://github.com/NixOS/nixpkgs/pull/63844

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63949
base-commit: 434667420e54a26d447fc4c0e3532370d42a8c9a
