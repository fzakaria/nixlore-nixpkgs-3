From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling dconf doesn't create /etc/dconf/db
Date: Sun, 19 Apr 2020 11:12:04 +0000
Message-ID: <85546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85546
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I put ``dconf.enable = true;`` in my config, rebuild and reboot, dconf doesn't work: ``failed to commit changes to dconf: The connection is closed``.
When I run ``dconf update`` I get ``error: Error opening directory “/etc/dconf/db”: No such file or directory``.
The directory indeed doesn't exist. When I create it manually, (and run ``dconf update``, not sure if that's needed), dconf works.
I'm not running any desktopmanager, just i3.

**To Reproduce**
Steps to reproduce the behavior:
1. put ``dconf.enable = true;`` in your config
2. rebuild
3. reboot

**Expected behavior**
Programs using dconf should be able to commit changes when you enable it.

**Notify maintainers**
@hedning
@jtojnar
@worldofpeace


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.106-rt46, NixOS, 20.09pre221706.b61999e4ad6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(bart): `""`
 - channels(root): `"nixos-20.09pre221706.b61999e4ad6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85546
