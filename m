From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice-fresh: 6.3.0.4 -> 6.3.2.1
Date: Tue, 10 Sep 2019 12:06:51 +0000
Message-ID: <68414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68414
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The main motivation was to drop gtk2/qt4 - the updated version was just a side-effect...

Support for both gtk2 and qt4 has been deprecated, so dump that.

Also add support for Qt5 and KDE.

Now, in an ideal world, the following should also happen, but I wanted to get some feedback on this first (and hopefully have this be part of .09):

1. `still` hasn't been touched - we should at the very least dump gtk2/qt4 from there as well.
2. when building the ```-kde``` variant, we should not build with gtk3 support at all (assuming that is possible)
3. the expression for ```-still``` and ```-fresh``` are almost identical. They should be merged into a single function.

Known issues:
1. If you build libreoffice-kde and run it with ```SAL_USE_VCLPLUGIN=gtk3``` it works, but the icons are messed up.

Closes #57846

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68414
base-commit: 1d483896b1b4cf173dcebe3c9818e781f634f155
