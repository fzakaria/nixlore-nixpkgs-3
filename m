From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox fsck breaks NixOS's fsck handling logic
Date: Tue, 08 May 2018 12:23:09 +0000
Message-ID: <40174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40174
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code in `stage-1-init.sh` runs `fsck $fsckFlags "$device"`:

https://github.com/NixOS/nixpkgs/blob/c2b668ee7264000b10d554754150ea9305b6ef3d/nixos/modules/system/boot/stage-1-init.sh#L260-L277

This `fsck` seems to be the generic wrapper that calls the corresponding fsck for the corresponding filesystem type, like `fsck.ext4`.

Note in the above code how NixOS has (correct) code to handle the exit code, e.g. when the bits of decimal `2` or `4` are set in the exit code (see `man fsck`).

But the generic fsck wrapper seems to not correctly pass through the exit code.

On my server I get this boot failure:

```
Checking /dev/disk/by-label/root...
fsck (busybox 1.27.2)
[fsck.ext4 (1) -- /mnt-root/] fsck.ext4 -a /dev/disk/by-label/root
root: Superblock hint for external superblock should be 0x97f.  FIXED.
root: 73146/122093568 files (0.5% non-contiguous), 8267968/488345344 blocks
Warning: fsck.ext4 /dev/disk/by-label/root terminated by signal 1
fsck on /dev/disk/by-label/root failed.

An error occurred in stage 1 of the boot process, which must mount the
root filesystem on '/mnt-root' and then start stage 2. Press one
of the following keys:

  r) to reboot immediately
  *) to ignore the error and continue
```

Here `fsck.ext4` found a fixable problem and fixed it, then exiting with exit code 1 as expected.
**But the generic `fsck` wrapper tuns that into exit code 8**.

**As a result, in `stage-1-init.sh` the wrong if-branch is taken**,
and my server is stuck waiting for a key to be pressed instead of booting through.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40174
