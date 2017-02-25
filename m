From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Separate Qt 5 packages from dependent libraries
Date: Sat, 25 Feb 2017 17:27:42 +0000
Message-ID: <23180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23180
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `qt5` package set contained packages that are part of Qt 5, and packages which only depend on Qt 5. This is inappropriate for several reasons, foremost that it may lead to confusion with users.

The documentation for creating Qt and KDE packages was also out-of-date.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` N/A: only documentation packages changed
- [x] Tested execution of all binary files (usually in `./result/bin/`) N/A: only documentation packages changed
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

ATTN @gebner @romildo I had to make substantial changes to your packages to fix evaluation errors. Please do not import Qt 5-based package sets, but import individual packages instead. Please make sure you are using `wrapQtProgram` as necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23180
base-commit: 09e191c22bbfad965a9b5469d5e0ac25b693036f
