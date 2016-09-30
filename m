From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mismatch between /etc/systemd/user and /run/current-system/sw/lib/systemd/user
Date: Fri, 30 Sep 2016 19:45:17 +0000
Message-ID: <19110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19110
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to debug why systemd couldn't find a user service, I incorrectly assumed I could check `/run/current-system/sw/lib/systemd/user`. But it turns out that this path is not used by systemd ([reference](https://github.com/NixOS/systemd/commit/9cfa7fb2cf17818f64e73c39f9389ca2d1462440)).

In my opinion this is at least a bit misleading. We shouldn't link `/lib/systemd/user` (the responsible line even has a [todo](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L107) attached).

This is most probably the same for `/etc/systemd/system` and `/etc/systemd/system-generators`(what about `systemd-sleep`?)
### Steps to reproduce
- Install a package that has a user unit to the system package set
- The unit file appears in `/run/current-system/sw/lib/systemd/user`
- `systemctl --user cat <unit>` won't work (neither does start, etc.)

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19110
