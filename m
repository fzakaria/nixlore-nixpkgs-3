From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Technical Details section should be easier to fill out, more comprehensive, and usable in IRC
Date: Sun, 30 Jul 2017 01:39:12 +0000
Message-ID: <27758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27758
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It is a bit annoying to fill out the technical details. Frequently, on IRC we want to get the same information but it is cumbersome to ask for all the information.

Sometimes it won't go right, and users will be confused by the results: https://github.com/NixOS/nixpkgs/issues/27757

Sometimes, we need more information that is hard to ask for, or maybe a person giving support doesn't know how to ask for it.

I propose we create a tool that automatically describes a user's system with few dependencies so it is easy to access and run. Maybe even preinstall on NixOS.

One thing we may want to include in it is:

 - `nix-instantiate -v '<nixpkgs>' -A hello`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ lsb_release -a
The program ‘lsb_release’ is currently not installed. You can install it by typing:
  nix-env -iA nixos.lsb-release
```
* Nix version: (run `nix-env --version`)
```
$ `nix-env --version`
error: no operation specified
Try ‘nix-env --help’ for more information.
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ ^[[200~nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion~
zsh: bad pattern: ^[[200~nix-instantiate
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

ok I ran it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27758
