From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] V8 6.2.414.15
Date: Sun, 24 Sep 2017 10:02:22 +0000
Message-ID: <29726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Current version of V8 shipped with NixOS 5.4 is pretty old, actually it was published a year ago.
Since then updating was problematic, since upstream changed from Gyp to GN build system

This pull request packages GN (again, it was included once and then removed) and introduces a new package `v8_6_x` which packages current V8 version from Chromium/V8 beta release channel -- currently version 6.2.414.15

I also added a little `update.sh` shell script that updates the package recipe to latest V8 dependencies so future updates should be way easier

###### Caveats

The reason for me adding a new package and not simply upgrading "v8" was that due to re-packaging currently two features are lost, that the old package had
* `static` flag, to trigger static compilation & linking
* macOS support, can't test that as I don't have Mac hardware at hand

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29726
base-commit: 6ef8cad2a7683e933411a3ff1c1cb70c4e45032b
