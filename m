From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxkbcommon: set X11 locale directory
Date: Sun, 19 Jun 2016 14:28:08 +0000
Message-ID: <16340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16340
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

xkbcommon exposes a Compose(5) API for programs that want to detect e.g. similar letters (i.e. áå matches a) using the libX11 compose map. This fixes the "Failed to get keyboard compose table. Trying to limp on" warning emitted when programs attempt to use this API.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've verified that `rofi` no longer shows the XKB warning. CC @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16340
base-commit: e2fd5aa3ce9de377f1b39c141190305552ad78f6
