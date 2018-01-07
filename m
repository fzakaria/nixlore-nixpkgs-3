From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/skel is not being used for createHome
Date: Sun, 07 Jan 2018 22:51:21 +0000
Message-ID: <33586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33586
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When creating a user with a home directory through NixOS using `users.users.myuser.createHome = true;`, a directory is created for that user. This is done through `useradd --create-home` as can be seen here: https://github.com/NixOS/nixos/blob/5f444a4d8d49a497bcfabe2544bda264c845653e/modules/config/users-groups.nix#L260
When `useradd` is used in other distros it is possible to define the initial home directory contents using `/etc/skel/`. This doesn't seem possible in NixOS.

One attempt I made was doing the following:
```
environment.etc."skel/.config/openbox/rc.xml".text = "";
```
~~However, this isn't being picked up. Any idea why?~~
It is not being picked up because `/etc/` isn't available in this form when `useradd` is being called (build vs system).

Additionally, `useradd` has a `--skel` option to explicitly specify which directory should be used for the home directory structure. It would be really helpful to expose this option in NixOS, just like the `users.users.<name?>.initialHashedPassword`. Maybe `users.users.<name?>.initialHomeContents` or `users.users.<name?>.skel`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33586
