From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Redo DBus configuration
Date: Thu, 16 Feb 2017 12:46:05 +0000
Message-ID: <22864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-279516720. We now don't use any extra configuration files. Instead we embed our configuration into the main config using XSLT. See the issue and description in commits on why this is necessary.

With this `blueman` starts correctly for me in a virtual machine.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @layus (was interested in previous DBus changes)

XSLT solution is heavily ~~copied from~~inspired by `makeFontsConf`  -- thanks to original authors!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22864
base-commit: 7832806e205493482b349c0a53dbc3e4b1412456
