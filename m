From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Handle lvm cached volumes properly
Date: Tue, 17 May 2016 10:53:49 +0000
Message-ID: <15516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15516
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some work to do to get proper activation of lvm cached volumes in initrd. I currently have a rootfs cached lv, so I care.

When activating the lv (vgchange -a y in our stage1) it wants to call /usr/sbin/cache_check (from thin_provisioning_tools) or it refuses to activate it. I tested this on stage1, but may affect stage2 as well.

Currently I implemented a quick hack in this commit: https://github.com/viric/nixpkgs/commit/497d5e0b1fd5be2af39b91a3f2fe1df7b5d9c85d

But there may be other options:
- Make lvm2 find thin_provisioning_tools. That may help only for stage 2, and it makes lvm2 depend on them.
- Set a lvm.conf file in initrd that sets the absolute path to cache_check

A new nixos module would help, too, that included the modules "dm-cache", "dm-cache-smq", "dm-cache-mq", "dm-cache-cleaner" to stage 1.

What do you think? How to proceed? @aszlig @domenkozar @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15516
