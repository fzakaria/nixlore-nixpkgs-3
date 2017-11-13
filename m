From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8723bs: Only include in enableAllFirmware if valid
Date: Mon, 13 Nov 2017 19:34:13 +0000
Message-ID: <31619.c344032026@nixpkgs.nixlore.dev>
In-Reply-To: <31619@nixpkgs.nixlore.dev>
References: <31619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31619#issuecomment-344032026
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig The test still fails for me but I am unsure why... It can't mount something?!

```
machine# mke2fs 1.43.7 (16-Oct-2017)
machine: must succeed: mount LABEL=nixos /mnt
machine# [    7.406404] NET: Registered protocol family 17
machine# [    7.409768] dhcpcd[674]: eth0: soliciting a DHCP lease
machine# [    7.410760] dhcpcd[674]: eth0: offered 10.0.2.15 from 10.0.2.2
machine# '/nix/store/1hlam3dg6qkdlr1i44k09cmirfz5clf9-busybox-1.27.2/bin/ln' -> '/nix/store/rglbbv9ikd1afwk90jvgf90dkjhl23ic-extra-utils/bin/ln'
machine# [    1.577882] systemd[1]: Unnecessary job for /dev/disk/by-uuid/b021d3f8-c201-4bde-9747-c81eb18156e5 was removed.
machine# '/nix/store/1hlam3dg6qkdlr1i44k09cmirfz5clf9-busybox-1.27.2/bin/grep' -> '/nix/store/rglbbv9ikd1afwk90jvgf90dkjhl23ic-extra-utils/bin/grep'
machine# [    1.578905] systemd[1]: Reached target Remote File Systems.
machine# [    1.579561] systemd[1]: Listening on /dev/initctl Compatibility Named Pipe.
machine# [    7.415325] dhcpcd[674]: eth0: leased 10.0.2.15 for 86400 seconds
machine# [    1.580389] systemd[1]: Created slice System Slice.
machine# [    1.581251] systemd[1]: Mounting Huge Pages File System...
machine# [    7.618466] EXT4-fs (vda3): mounting ext3 file system using the ext4 subsystem
machine# [    1.582263] systemd[1]: Mounting Kernel Debug File System...
builder for ‘/nix/store/cqhp3z5lsb5dcvzpq4jcsgbkmk1sdpp8-vm-test-run-installer-luksroot.drv’ failed with exit code 255
error: build of ‘/nix/store/cqhp3z5lsb5dcvzpq4jcsgbkmk1sdpp8-vm-test-run-installer-luksroot.drv’ failed
```
