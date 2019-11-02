From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS does not start degraded mdadm raid1 arrays from initrd/initramfs
Date: Sat, 02 Nov 2019 18:41:28 +0000
Message-ID: <72608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72608
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A degraded mdadm raid1 array that is used as rootfs will fail to be assembled and halt the boot.

**To Reproduce**
1. Have mdadm raid1 array as rootfs.
2. Fail one disk
3. Reboot.

**Expected behavior**
Booting should succeed, with degraded array.

**Additional context**
I noticed this issue in 2017 (https://github.com/NixOS/nixpkgs/issues/31840). Since then I've been working around this bug with:

```
  boot.initrd.preLVMCommands = ''
    for dev in /dev/md*; do
        if [ -b "$dev" ]; then
            mdadm --run "$dev"
        fi
    done
  '';
```

Upstream mdadm comes with systemd services to handle this case (degraded arrays), but it assumes running systemd in the initrd/initramfs. So this issue might be automagically fixed if/when https://github.com/NixOS/nixpkgs/issues/72401 is implemented.

I believe running degraded arrays works out of the box on distros that use dracut initramfs (e.g. fedora).

For info about the systemd initrd interface, see here: https://www.freedesktop.org/wiki/Software/systemd/InitrdInterface/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72608
