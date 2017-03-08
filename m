From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build error with hardware.bumblebee.driver = "nouveau";
Date: Wed, 08 Mar 2017 10:07:59 +0000
Message-ID: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description and Steps to reproduce

when building unstable with
```
hardware.bumblebee = {
    enable = true;
    connectDisplay = true;
    driver = "nouveau";
  };
```
i get
```
$ nixos-rebuild build
building Nix...
building the system configuration...
error: cannot coerce null to a string, at /nix/store/isr4qfjhl62khy86kji9nsr4l4rn3wqg-nixos-17.09pre102667.2839b10/nixos/lib/strings.nix:85:38
(use ‘--show-trace’ to show detailed location information)
```
when i build with
```
 hardware.bumblebee = {
    enable = true;
    connectDisplay = true;
  #  driver = "nouveau";
  };
```
 it builds the system

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23628
