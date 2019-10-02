From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.*: set XFILESEARCHPATH for all xorg apps if applicable
Date: Wed, 02 Oct 2019 10:00:17 +0000
Message-ID: <70239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70239
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make xorg apps look as intended. Most notable change: xmag color picker is usable now.

###### Commit description

Before this commit, only two apps had properly configured resource paths: bitmap and xcalc.  This commit automates and generalizes it to the rest of xorg.* apps.

xorg.bitmap: bin/bitmap-color is no longer installed.  If you would like bitmap to be viewable in color, please refer to `man 1 bitmap`, selection COLORS.  The described method is also applied to some other affected apps.

Affected apps are:
- bitmap
- editres
- oclock
- viewres
- xcalc
- xclock
- xconsole
- xdm
- xfd
- xfontsel
- xgc
- xload
- xmag
- xmessage
- xmore
- xsm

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

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70239
base-commit: b9948763f54d1ad7710f93d7d5a5365f8739afd3
