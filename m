From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-open in plasma5 fails when multiple desktop files for the same firefox exist and some are invalid
Date: Sat, 25 Mar 2017 12:47:30 +0000
Message-ID: <24316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24316
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

i started with
```
$ ls .local/share/applications/userapp-
userapp-Evolution-408OGY.desktop  userapp-Nightly-4M6KHY.desktop    userapp-Nightly-HJV0HY.desktop    userapp-Nightly-YSBYXY.desktop    
userapp-Nightly-38WZGY.desktop    userapp-Nightly-5HOWVY.desktop    userapp-Nightly-PIFGHY.desktop 
```
and xdg-open would fail

after i deleted them and restarted firefox, it asked for being the default again,
xdg-open started to work, the file named `userapp-Nightly-QX3WXY.desktop` was created

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24316
