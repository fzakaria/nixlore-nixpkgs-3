From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] glib: Add variable for overriding schemas
Date: Wed, 15 Nov 2017 03:09:43 +0000
Message-ID: <31683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a part of [GNOME 3.26 update](https://github.com/NixOS/nixpkgs/pull/29392). I would like to get input from glib maintainers (@lovek323, @raskin) & co.

I assume we prefer introducing custom enviroment variable to blocking an existing one? Though, if we used the existing one, user could always override it, only losing the defaults from NixOS module.

###### Motivation for this change
For some reason, the GNOME 3.26 update broke the overrides. It turns out the overrides now need to come before the overridden schemas in the `XDG_DATA_DIRS` variable. This is not possible in general due to applications prefixing the variable (e.g. in `wrapGAppsHook`).

To fix this, a new environment variable `NIX_GSETTINGS_OVERRIDES_DIR` was introduced. It has greater priority than `XDG_DATA_DIRS` but lower than `GSETTINGS_SCHEMA_DIR`. A separate variable was chosen in order not to block the built-in one for users.

###### Things done

I tested the module with `GSETTINGS_SCHEMA_DIR` variable, which is basically the same. Will test with the proper one once it builds.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31683
base-commit: 95997376c0e5a055da147231a1c24afb54eeec48
