From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5: more reproducible builds
Date: Fri, 02 Dec 2016 12:45:35 +0000
Message-ID: <20856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20856
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Eliminate ``$(mktemp -d)`` in source directory of each qt5 dependant package, which affect include paths, and at least debug information in resulting binaries.
Instead of ``tmpXXXXXX`` custom fixed directory used -- ``__nix_qt5__``.

I tested at least on virtualbox, qastools, and couple more applications depends on qt5.5 and 5.6. Change similiar for all qt5.x

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---


Avoid mktemp -d in sources, where pathnames can affect result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20856
base-commit: 19fd547a7fee2665ba562933cc385a5fbe0f63a9
