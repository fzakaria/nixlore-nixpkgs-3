From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `julia`, `libgit2-glib` (and therefore `gitg`) broken by `libgit2` upgrade
Date: Mon, 10 Apr 2017 22:09:35 +0000
Message-ID: <24807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24807
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`libgit2-glibg` depends on `libgit2-0.24.X`. b4c7979363f52ccc0f71823f3bcd2c8e9e7b52c3 upgrades this to `libgit2-0.25.1`, which breaks `libgit2-glib`.  While that could be upgraded to an unstable version, that, in turn, breaks `gitg`.

### Steps to reproduce

Attempt to build `gitg` at HEAD.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24807
