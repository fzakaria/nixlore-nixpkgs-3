From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mate.mate-control-center: look up keyboard shortcuts in system data dirs
Date: Mon, 29 Apr 2019 01:51:17 +0000
Message-ID: <60401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60401
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes https://github.com/NixOS/nixpkgs/issues/60400.

> The mate keybinding properties does not include window management actions, provided by the marco (the mate window manager) package.

![Screenshot from 2019-04-28 22-29-45](https://user-images.githubusercontent.com/1217934/56873203-17e96d80-6a07-11e9-9478-065f187f0b4f.png)

Mate control center looks for keybinding shortcuts in files located at `${mate-control-center}/share/mate-control-center/keybindings/`.

Marco installs its keybinding shortcut files at `${marco}/share/mate-control-center/keybindings/`, which is not being used by the mate control center.

This PR:
-  changes mate control center to look for keybinding shortcut files in the system data dirs (defined by the `XDG_DATA_DIRS` environment variable in the freedesktop standards), inspired by `gnome-control-center`
- adds `${marco}/share` to `XDG_DATA_DIRS` in the wrapper for the mate control center applications.

Tested on a virtual machine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60401
base-commit: ff5601a7d64a340f1e26f7e7a3e3f9a0c5ae2bbe
