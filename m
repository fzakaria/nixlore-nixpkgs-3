From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] conan: init at 0.21.2
Date: Thu, 13 Apr 2017 00:14:35 +0000
Message-ID: <24865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24865
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Conan](https://conan.io/) is a cross-platform package manager for C/C++.
@igsha has already laid out most of the work for this change (see [his conan branch](https://github.com/igsha/nixpkgs/tree/conan)). It was just missing a little bit, so here it goes 👍    
Additionally this PR includes a commit from still unmerged PR #24131, since `conan` also depends on `pythonPackages.distro` that is initialized there.   

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
  - this is aliased as `nix.useChroot` so I hope I have tested it with command below
- [x] Tested using buildtime sandboxing (`nix-build . --option build-use-chroot true -A conan`)
- [x] Tested using runtime sandboxing (`nix-shell -I nixpkgs=. --pure -p conan`)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  - no pkgs depend on these additions
  - `node-semver` has a test error (reported in podhmo/python-semver#4), but still builds fine and dependent application conan runs
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - tested by building [starting tutorial](http://docs.conan.io/en/latest/getting_started.html#a-timer-using-poco-libraries)
  - you need `gcc`, `gnumake` and `cmake` to build the tutorial, but they are not runtime dependencies
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24865
base-commit: 1fd7bf9ee3e7e26526aca139ea881afd478932c3
