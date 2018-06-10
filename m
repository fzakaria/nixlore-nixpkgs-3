From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no_x_libs breaks NixOS due to pinentry change
Date: Sun, 10 Jun 2018 21:29:31 +0000
Message-ID: <41812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41812
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting `environment.noXlibs = true` breaks `pinentry`. The reason being that `all_packages` defines `pinentry` and `pinentry_ncurses` as follows:
```nix
  pinentry = callPackage ../tools/security/pinentry {
    libcap = if stdenv.isDarwin then null else libcap;
  };

  pinentry_ncurses = pinentry.override {
    gtk2 = null;
  };
```
Which then `no-x-libs` overrides with,
```
      pinentry = pkgs.pinentry_ncurses;
```
Resulting in an infinite loop.

This appears to be a regression due to bd0d5217749201a9f96fc8c5921a21bbe11eb3f8.

### Steps to reproduce

Set `environment.noXlibs = true`, try to build `system`.

## Technical details

Using `nixpkgs` 41cdec2e513dbf78ab0fae5a493f0f8b1354ca5e.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41812
