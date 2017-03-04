From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Generalize Fontconfig options
Date: Sat, 04 Mar 2017 21:04:35 +0000
Message-ID: <23503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23503
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

The `config.fonts.fontconfig.ultimate` module provides a number of options which do not actually require the `fontconfig-ultimate` patches; however, these options were still not available on NixOS without setting `config.fonts.fontconfig.ultimate.enable = true`.

The KDE Plasma desktop will now respect the default system-wide Fontconfig settings when it is first started. (Of course, the user may still choose to override the font choices in the System Settings module.)

### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23503
base-commit: 9aed6ccb4b2ee16b898973572e4b6ed7d56ddfe0
