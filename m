From: "garrett-hopper" <garrett-hopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patch systemd-nspawn to check /etc/localtime against /etc/zoneinfo instead of /usr/share/zoneinfo
Date: Mon, 25 May 2020 03:42:18 +0000
Message-ID: <88852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88852
X-GitHub-Login: garrett-hopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Whenever a `systemd-nspawn` instance is started, this message is logged: `/etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.`.
This seems to be due to NixOS using `/etc/zoneinfo` instead of `/usr/share/zoneinfo`.

**To Reproduce**
Steps to reproduce the behavior:
1. `mkdir tmp`
2. `systemd-nspawn -D tmp`
```
Spawning container tmp on /home/garrett/dld/tmp.
Press ^] three times within 1s to kill container.
/etc/localtime does not point into /usr/share/zoneinfo/, not updating container timezone.
execv(/bin/bash, /bin/sh) failed: No such file or directory
Container tmp failed with error code 1.
```

**Expected behavior**
`systemd-nspawn` should not log this message and should perform it's normal behavior of updating the container's timezone.

**Potential solution**
Add a patch to https://github.com/NixOS/nixpkgs/blob/a2d5351b6361cd33fe7e1806410067e10f1d44b7/pkgs/os-specific/linux/systemd/default.nix#L46 to update https://github.com/systemd/systemd-stable/blob/v245-stable/src/nspawn/nspawn.c#L1657 to look for NixOS's `/etc/zoneinfo` directory.

**Notify maintainers**
@andir @edolstra @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88852
