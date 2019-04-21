From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.box2d: fix build by moving swig2 to nativeBuildInputs, remove box2d dependency
Date: Sun, 21 Apr 2019 23:11:40 +0000
Message-ID: <59993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59993
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
...fix build by moving swig2 to nativeBuildInputs

Looking at the future of this package, the original source appears to be unmaintained, and the pypi entry's homepage is an old broken googlecode.com address.

It's probably worth looking at switching to one of the forks, but which one I'm not particularly sure. I'm not sure how one would gauge the credibility of these sources - https://github.com/pybox2d/pybox2d probably looks the most promising, but then again, anyone can register the "pybox2d" github organization. The bonus from switching upstream would be being able to pull the complete package from github including the tests, which we could then enable.

**Edit:** Looking at this closer, I realized I was able to remove the `pkgs-box2d` `buildInput` entirely. This dependency turns out to be completely unnecessary - the pypi package includes its own bundled copy of the source (I know - ew.) and building without `pkgs-box2d` results in a binary-identical `.so`.

This has the side-effect of enabling this package on darwin, which was previously restricted by the apparently linux-only `pkgs-box2d`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59993
base-commit: 41d594b44828544f26f98792ea8e600addda195d
