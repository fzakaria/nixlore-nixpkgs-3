From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_librsvg:_2.42.3_=E2=86=92_2.42.4?=
Date: Wed, 09 May 2018 02:07:16 +0000
Message-ID: <40197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changes: https://gitlab.gnome.org/GNOME/librsvg/blob/2.42.4/NEWS

I also enabled [installed tests](https://github.com/NixOS/nixpkgs/issues/34987), which you can run using `env XDG_DATA_DIRS=$(nix-build -A librsvg.installedTests)/share nix-shell -p gnome-desktop-testing --run 'gnome-desktop-testing-runner'` but at the moment it fails because they refer to `/build` directory. ([upstream bug](https://gitlab.gnome.org/GNOME/librsvg/issues/259))

Regular tests are still failing, opened an upstream issue: https://gitlab.gnome.org/GNOME/librsvg/issues/258

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40197
base-commit: 03308d12985472166d8cadfa169b65329b6d1b36
