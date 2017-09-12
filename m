From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nextcloud-client: miscellaneous fixes
Date: Tue, 12 Sep 2017 00:19:33 +0000
Message-ID: <29256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29256
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been maintaining a version of this [outside of nixpkgs](https://github.com/eqyiel/nixos-config/blob/0096911831147821e709e0c07e46ebe09810c12b/pkgs/nextcloud-client/default.nix) for a while and since this is a thing now I would like to contribute the difference to this expression.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

- enabled parallel building
- use existing cmake* attrs rather than manipulating cmake flags in preConfigure
- use inotify for more efficient monitoring of file changes
- provide gnome-keyring integration when built with `withGnomeKeying = true;`

I'm not sure if adding `gnome_keyring` to `LD_LIBRARY_PATH` is the correct way to go about this, but it's what worked for me.

@caugner thanks for your work on this package.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29256
base-commit: a7637b37955f1beacfe6c0b153fb11e086bb4762
