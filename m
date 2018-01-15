From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slock: add configuration-hint to the description
Date: Mon, 15 Jan 2018 21:06:35 +0000
Message-ID: <33912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33912
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing "slock" and trying to use it, you get the error-message
> slock: unable to disable OOM killer. Make sure to suid or sgid slock.

The solution is to use  `programs.slock.enable = true;` as described on https://nixos.wiki/wiki/Slock


So, I suggest to modify the long description of the slock package to:

>      longDescription = ''
>        Simple X display locker. This is the simplest X screen locker.
>
>        Note that since slock requires root-priviledges on X11 for accessing passwords
>        and protecting itself from OOM killing, `programs.slock.enable = true;` must be
>        added to /etc/nixos/configuration.nix to be able to use slock.
>      '';

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33912
