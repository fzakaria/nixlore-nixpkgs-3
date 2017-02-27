From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell: ghc710 packages cleanup
Date: Mon, 27 Feb 2017 20:14:59 +0000
Message-ID: <23250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23250
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dependency cycle between semigroups and QuickCheck:
The specific cycle is part of the commit message. I simply disabled the test suites for hashable and unordered-containers altogether. I'm not sure if there is a better way.

Removing obsolete packages from configuration:
There are a few references to specific versions of packages in ```configuration-ghc-7.10.x.nix```. Many (most?) of them are not included in ```hackage-packages.nix``` and fail to evaluate. I deleted those which where only referenced by themselves. That seemed reasonable, but there are more occurrences e.g. in ghc-mod which also don't evaluate. I'm not sure what the general process is in regards to this.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23250
base-commit: c710a2d477e8d1bb0f6431c275a3c7af65ace7de
