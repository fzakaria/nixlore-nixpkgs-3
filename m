From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Wed, 08 Feb 2017 20:47:45 +0000
Message-ID: <22571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dynamic libraries built with nix use a pure version of CF, this can cause issues when it also depends on frameworks.

Fixes #22450, #20484

Packages that are fixed by this without setting `DYLD_LIBRARY_PATH` with a wrapper.

- [x] gnupg
- [x] graphviz
- [x] libnfc
- [x] libusb
- [x] racket
- [ ] python-pyqt (python depends on the pure CF)


###### Things done

- [x] Tested using without xcode
- Built on platform(s)
   - [x] macOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @copumpkin @pikajude @johbo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22571
base-commit: 6fce6c9adb5dd252c09aea9fe2c5d26c8264d6b7
