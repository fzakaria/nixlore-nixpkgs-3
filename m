From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell doesn't work in the background
Date: Wed, 05 Apr 2017 22:23:53 +0000
Message-ID: <24661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24661
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix-shell will not work in the background, at least when used from a shebang. It immediately stops and does not continue until foregrounded.


### Steps to reproduce
- Create file "test" with contents:
```bash
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash
echo "This should print immediately and exit"
```
- set file to be executable
- execute in the background - `./test &`
- line does not print
- foreground the process - `fg`
- it will print the line and exit now

## Technical details

* System: NixOS 17.09pre104936.b0d07aa894 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre104936.b0d07aa894"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24661
