From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: fix build
Date: Sun, 20 Aug 2017 09:51:26 +0000
Message-ID: <28421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28421
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #27600

This commit do the following:
1. removes `nativeBuildInputs = [ qt5.qmake ];`, which was added by @ttuegel . This change makes `rstudio` built again. Although I have no idea why removing `qt5.qmake` from `nativeBuildInputs` will fix the problem and I am not very sure if this is the correct fix (maybe this breaks cross compiling or something?).
2. change `${qt5.qmake}/bin/qmake"` to `$NIX_QT5_TMP/bin/qmake"`, since this is the correct path to find `qmake` binary.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28421
base-commit: d25a9f57e380e780765f9ee54ad86b68515b4b48
