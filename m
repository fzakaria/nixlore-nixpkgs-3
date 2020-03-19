From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.spyder: add v3.x
Date: Thu, 19 Mar 2020 02:15:31 +0000
Message-ID: <82910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82910
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

cq-editor requires the library Spyder v3, which in turn requires Spyder-kernels v0.x. I've added them as `python3Packages.spyder_3` and `python3Packages.spyder-kernels_0_5` respectively.

I haven't touched the spyder application (v4), `pythonPackages.spyder` or `pythonPackages.spyder-kernels`.

Also, I enabled tests on `python3Packages.spyder-kernels_0_5` and got them to pass (with the exception of the tests for their optional UMR feature, which make assumptions about the filesystem that fail in nix).

Regarding the still broken Spyder v4, it requires Jedi 14.0 but we have 15.2. If this commit sticks https://github.com/spyder-ide/spyder/commit/694f1cecd14ad9f034fbffcce00f5b1da4e8f2ec, the next release of Spyder should have Jedi pinned to 15.2. So if the stars align and no one bumps our Jedi version we might get it working then.

Related to #80083

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cq-editor builds fine. `pythonPackages.spyder` builds for python 3.6 and 3.7, but `python35Packages.sqlalchemy`, `python38Packages.rope` are currently broken preventing builds on those versions of Python.

I think this will need to be backported to release-20.03 as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82910
base-commit: eb3e75e78832461c2462b9a5280b8a19cfc5246b
