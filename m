From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl privilages lost when enabling emacs daemon
Date: Wed, 07 Feb 2018 13:32:14 +0000
Message-ID: <34698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34698
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when the emacs daemon is enabled, and then the system is rebooted, users will lose privilages to type certain commands and be required to authenticate, for example `systemctl shutdown` or `udiskctl mount <something>` will require the user to enter their password (which they shouldn't have to)

### Steps to reproduce

* add `services.emacs.enable = true;` to `/etc/nixos/configuration.nix`.
* reboot
* attempt to use systemctl commands

## Technical details

I cannot provide technical details, since I am not running NixOS right now, however this issue did affect me on several different versions of 17.03 before I figured out the cause.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34698
