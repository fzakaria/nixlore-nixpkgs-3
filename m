From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 10:55:44 +0000
Message-ID: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`atlas` takes ages to build, is optimized for the build machine and doesn't currently build on aarch.

I tried to figure out why the `liblapackWithAtlas` dependency is needed for giac and I couldn't find a reason. [gentoo](https://github.com/cschwan/sage-on-gentoo/blob/d598cc29686636fd4fc53f358dc84aeae8f3f6d5/sci-mathematics/giac/giac-1.2.3.57.ebuild) (at least in its sage overlay, I couldn't find another package) and [debian](https://salsa.debian.org/science-team/giac/blob/master/debian/control) don't have a dependency on giac. I couldn't find any mention of it on giacs [homepage](https://www-fourier.ujf-grenoble.fr/~parisse/giac.html) either.

Nothing besides sage depends on giac, so I couldn't use that as a test either. So unless the maintainer @symphorien remembers the original reason to include that dependency, I propose we remove it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40430
base-commit: a2981671523416ad5c9a49de8c16ac8fccb2306b
