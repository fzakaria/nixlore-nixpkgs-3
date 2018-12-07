From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Fri, 07 Dec 2018 14:42:28 +0000
Message-ID: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`pythonPackages.tlslite` has a [test failure](https://github.com/trevp/tlslite/issues/121) on Python 3.7. @tomato42, a commiter of tlslite and author of [tlslite-ng](https://github.com/tomato42/tlslite-ng) said, that tlslite is abandoned (last commit 2015) and tlslite-ng should be used as a drop in replacement.

As it doesn't seem to be adopted widely, I believe that it is suitable to mark `tlslite` as broken. `tlslite-ng` can be dropped-in without much of a hassle.

###### Things done

- Init `pythonPackages.tlslite-ng`
- Mark `tlslite` as broken
- Migrate all occurences of `tlslite` to `tlslite-ng`.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51664
base-commit: f0ea741a9afaba86bb48ec2750874e2f6c03693d
