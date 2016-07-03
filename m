From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openrct2: init at 0.0.4
Date: Sun, 03 Jul 2016 22:35:16 +0000
Message-ID: <16685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16685
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package is currently missing from nixpkgs, and this fixes that :)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Not familiar with either sandboxing or nox-review and didn't find out about their existence until I went to create a PR (nor does anything really seem to explain this), so I haven't done those steps yet.

This PR adds _two_ packages - `openrct2` (marked 'unfree') and `openrct2-engine` (marked GPL3). The reason for this is that OpenRCT2 is an RCT2 clone that is currently in a state where there are no original assets yet.  This means that in the majority of cases, the user will want to install the game using assets from the GOG installer for the original RCT2, and so that is the default.

Both for the purpose of Hydra builds and for users who want to use a different source for their game assets, the `openrct2-engine` package is available, which builds and installs _just_ the OpenRCT2 engine itself. The `openrct2` package will install `openrct2-engine`, extract the assets from the GOG installer (or ask the user for it if they haven't provided it yet), and then use a wrapper to load OpenRCT2 with the installed assets.

The wrapper currently modifies the OpenRCT2 configuration file in the user's home directory; unfortunately, this cannot be resolved until OpenRCT2/OpenRCT2#3981 is fixed.

Note that this package is only available in an i686 variant - this is intentional, as it is not currently possible to build a 64-bit version of OpenRCT2.

EDIT: Forgot to mention, I had to add  a callPackages_i686 to `top_level.nix` as well, as it didn't exist yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16685
base-commit: 511caf32255eb97226c53b7c97e424fd180d8ae7
