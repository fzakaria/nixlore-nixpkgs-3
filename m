From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE desktop effects not working
Date: Tue, 18 Apr 2017 08:42:47 +0000
Message-ID: <24988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24988
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

None of the keyboard shortcuts for my KDE desktop effects are working. For instance, I have enabled "Desktop Grid" for Ctrl+F8 but nothing happens when I press Ctrl+F8. Similar issue with all desktop effects I tried.

### Steps to reproduce

Enable KDE in nix configuration:
```
services.xserver.desktopManager.plasma5.enable = true;
```
In System Settings -> Desktop Effects, enable Desktop Grid. Apply the changes. Try using Ctrl+F8, nothing happens.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
17.09pre104410.65593e6 (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.8
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre104410.65593e6"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24988
