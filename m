From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious failed mount units block other services from starting
Date: Wed, 23 Apr 2014 15:46:21 +0000
Message-ID: <2362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2362
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With new systemd:

11:24 < rickynils> # systemctl status sys-fs-fuse-connections.mount
11:24 < rickynils> ● sys-fs-fuse-connections.mount - FUSE Control File System
11:24 < rickynils>    Loaded: loaded
(/nix/store/i2dnk2cjri4s4n96gfrnvciwjghscj7l-systemd-212/example/systemd/system/sys-fs-fuse-connections.mount)
11:24 < rickynils>    Active: inactive (dead)
11:24 < rickynils>            start condition failed at Wed 2014-04-23 14:29:03 CEST; 2h 51min ago
11:24 < rickynils>            ConditionPathExists=/sys/fs/fuse/connections was not met
11:24 < rickynils>     Where: /sys/fs/fuse/connections
11:24 < rickynils>      What: fusectl
11:24 < rickynils>      Docs: https://www.kernel.org/doc/Documentation/filesystems/fuse.txt
11:24 < rickynils>            http://www.freedesktop.org/wiki/Software/systemd/APIFileSystems
11:24 < rickynils> Apr 23 14:29:03 systemd[1]: Mounted FUSE Control File System.

This causes vboxnet0 and the EFI /boot automount to fail, as they depend on this mount unit.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2362
