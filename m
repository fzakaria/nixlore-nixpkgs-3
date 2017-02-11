From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-env -u` replaces nixos.audacious with nixos.audaciousQt5
Date: Sat, 11 Feb 2017 16:42:04 +0000
Message-ID: <22673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22673
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's a political question whether Qt is an upgrade from Gtk, but for whatever reason the Qt version appears to have text in the toolbar instead of icons, so I'd like to stick with the inferior Gtk for now.

## Issue description

nixos.audacious{,Qt5} have the same name, but versions 3.8 and 3.8.1 respectively.

### Steps to reproduce
```
$ nix-env -iA nixos.audacious
$ nix-env -u audacious
```
## Technical details
```
$ nixos-version
17.03pre100522.01fef3f (Gorilla)
$ nix-env --version
nix-env (Nix) 1.11.6
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre100522.01fef3f"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22673
