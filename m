From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Thu, 09 Apr 2020 23:19:04 +0000
Message-ID: <84858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It takes very long to install nerdfonts and it takes a lot of disk space considering most users' usage of only few specific fonts. With this change, a user can choose the fonts he wishes to install with:
```nix
nerdfonts.override {
  fonts = [
    "AnonymousPro"
    "Hack"
  ];
}
```
And only the necessary fonts will be downloaded and installed.

This should fix the build for macos and hence supersede https://github.com/NixOS/nixpkgs/pull/80690 (cc @uosis) .

###### Things done

- [x] Removed the outdated `pkgs/data/fonts/inconsolata-nerdfont/default.nix` and `pkgs/data/fonts/terminus-nerdfonts` as they are redundant now (cc @dmvianna).
- [x] Made the attributes `terminus-nerdfont` and `inconsolata-nerdfont` use `nerdfonts.override` with the proper `Fonts` attribute, for backwards compatibility.
- [x] Added a script that updates all fonts' shas (cc @FlorianFranzen & @jtanguy & @mmlb from https://github.com/NixOS/nixpkgs/pull/63079 )
- [x] Fixed some issues with the meta + added my self as maintainer.
- [x] Fix the build for Macos (Close https://github.com/NixOS/nixpkgs/pull/80690 ).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84858
base-commit: 807ca93fadd5197c2260490de0c76e500562dc05
