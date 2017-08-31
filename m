From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] mate: add the MATE desktop environment
Date: Thu, 31 Aug 2017 03:32:39 +0000
Message-ID: <28781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28781
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently `mate` is small set of packages from the [MATE desktop environment](http://mate-desktop.org/). This PR adds a few more packages, and a desktop option used by the `X11` service. With this the user will be able to log in to the MATE desktop environment.

Tested with `nixos-rebuild build-vm`.

Changes:
- `mate`: organize packages in base and extra
- `mate-desktop`: add maintainer
- `libmatekbd`: init at 1.18.2
- `libmatemixer`: init at 1.18.0
- `libmateweather`: init at 1.18.1
- `mate-menus`: init at 1.18.0
- `marco`: init at 1.18.1
- `mate-settings-daemon`: init at 1.18.1
- `mate-control-center`: init at 1.18.2
- `mate-panel`: init at 1.18.4
- `mate-session-manager`: init at 1.18.1
- `mate`: add the MATE desktop environment

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28781
base-commit: fb182034500aa71de27a86439f349f3654bae515
