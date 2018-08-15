From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Wed, 15 Aug 2018 10:33:57 +0000
Message-ID: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LightDM seems not installing dbus interface of AccountsService.

Systemd journal:
```
lightdm[1335]: Error updating user /org/freedesktop/Accounts/User1000: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: No such interface 'org.freedesktop.DisplayManager.AccountsService'
```
In `lightdm` package, it is contained:
```
% nix build -f '<nixpkgs>' lightdm
% ls result/share/dbus-1/interfaces | grep -i accounts
org.freedesktop.DisplayManager.AccountsService.xml
```
But in the current system:
```
% ls /run/current-system/sw/share/dbus-1/interfaces | grep -i accounts
org.freedesktop.Accounts.User.xml@
org.freedesktop.Accounts.xml@
```
### Steps to reproduce
```
services.xserver.displayManager.lightdm.enable = true;
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0, NixOS, 18.09.git.8483983 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre148970.b5b11e9da43"`
 - channels(mnacamura): `"nixpkgs-18.09pre148461.bf1b50cbc8f"`
 - nixpkgs: `/home/mnacamura/repos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45059
