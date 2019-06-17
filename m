From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] freecad: python3, qt5, occt7
Date: Mon, 17 Jun 2019 16:36:36 +0000
Message-ID: <63348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63348
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update all the FreeCAD dependencies.  Everything works as far as I could test, even [defeaturing](https://www.freecadweb.org/wiki/Part_Defeaturing) works now with the upgrade to OCCT 7.3.

 * Fixes the ``Assertion `!xcb_xlib_threads_sequence_lost' failed`` issue from #62442.
 * Packages pyside2.  FreeCAD requires includes and libraries that are not installed by the `setup.py` script, but only if we run cmake directly.  [archlinux also runs cmake directly](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/pyside2).
 * Coin3D updated to the current (git) version.  They haven't released anything in the last few years.
 * Fixes #51174.

cc maintainers @viric @tmplt @amiloradovsky

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63348
base-commit: 8ce3def3d80d30e641576c9380acd65c7ec6a9fe
