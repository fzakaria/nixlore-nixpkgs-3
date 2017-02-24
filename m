From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma 5: cannot disable kwallet
Date: Fri, 24 Feb 2017 19:57:35 +0000
Message-ID: <23156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23156
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using plasma 5, there is no way to disable kwallet.

* kwalletmanager is not available by default.

* And once installed (`nix-env -i kwalletmanager`), it is not possible to launch it as root so the configuration cannot be updated.

>KDE Wallet Configuration
>You are not allowed to save the configuration

### Steps to reproduce

In configuration.nix:
```
services.xserver.desktopManager.kde5.enable = true;
```
Then try to enter a password somewhere (wifi, git push etc...).

## Technical details
```
$ nixos-version
16.09.1694.019dcc3 (Flounder)
```
```
nix-env --version
nix-env (Nix) 1.11.6
```
```
[adfaure@nixos:~]$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.1694.019dcc3"
```
Thank you very much.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23156
