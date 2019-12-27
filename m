From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Fri, 27 Dec 2019 22:09:43 +0000
Message-ID: <76591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
Fix #76590

###### Things done
- Alter the extra-layouts module to set an existing conventional environment variable.
- Forward-port a [patch](https://gitlab.gnome.org/GNOME/gnome-desktop/commit/450446b5353e8231edded4d5b5db90a67a9fa9b7) to libgnomedesktop to honor it. It will be in upstream 3.36 but I understand that Markhor will ship with 3.34.

Targeting staging because it cascades through lots of GNOME derivations unfortunately.

- [x] _Function-tested in 19.09 and unstable_
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS **inapplicable**
   - [ ] other Linux distributions **inapplicable**
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) (gnome3 and gnome3-xorg passing)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`) **inapplicable**
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after) **inapplicable**
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lethalman @jtojnar @hedning @worldofpeace for GNOME 3
cc @rnhmjoj for x11/extra-layouts

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76591
base-commit: 5f6635144a27a4383cf97589a623cf9a671d7004
