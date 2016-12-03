From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME should probably add gtk to systemPackages, or else hicolor icons are missing
Date: Sat, 03 Dec 2016 00:13:44 +0000
Message-ID: <20874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20874
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In [system-path.nix](https://github.com/NixOS/nixpkgs/blob/1ac5869907a9bbe9bb361e9d1a248bbb848c8544/nixos/modules/config/system-path.nix#L137), we're running `$out/bin/gtk-update-icon-cache`. But when `gtk` is not in `PATH`, this executable does not exists. In effect, icon cache for `hicolor/` icons is not updated and the icons are not visible in GNOME applications view.

### Steps to reproduce

Turn on just GNOME with GDM, with no `gtk` or `gtk2` in `environment.systemPackages`. Log in. Press `<Super>`. More/less half of the icons are missing (the `share/icons/hicolor/…` ones).

## Technical details

* System: 16.09.1135.b833b10 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1135.b833b10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20874
