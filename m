From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 11:13:27 +0000
Message-ID: <24556.c291469226@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291469226
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johnramsden Your observations are still consistent with my diagnosis.

Let's assume that your Arch systems are not being initialized with a host id (which I think is what's happening).

Here's what happens when you move a ZFS pool from Arch to NixOS:

1. Your Arch system has not been initialized with a host id, so it will be equal to zero
2. Your Arch system sets the owner of the ZFS pool to have a host id equal to zero
3. You "move" the ZFS pool to NixOS
4. Since the pool has an owner with a host id set to zero, NixOS will skip the host check (see code here: https://github.com/zfsonlinux/zfs/blob/87f9371aefca857e7091dfdee3ec2d36b0de54c4/lib/libzfs/libzfs_status.c#L222) and therefore will not complain about opening the ZFS pool.

Here's what happens when you move a ZFS pool from NixOS to Arch:

1. Your NixOS system has been initialized with a host id, so it will be **not** be equal to zero
2. Your NixOS system sets the owner of the ZFS pool to have a host id (different than zero)
3. You "move" the ZFS pool to Arch
4. Since the pool has an owner with a host id different than zero, Arch will do the host check, which will fail because Arch doesn't have the host id equal to the one written in the ZFS pool.

Here's what happens when you move a ZFS pool from one Arch system to another Arch system:

1. Your Arch system has not been initialized with a host id, so it will be equal to zero
2. Your Arch system sets the owner of the ZFS pool to have a host id equal to zero
3. You "move" the ZFS pool to the other Arch system
4. Since the pool has an owner with a host id set to zero, the new Arch system will skip the host check and therefore will not complain about opening the ZFS pool.

This is the only explanation I can think of that seems to fit what you are observing.

Here are the problems with the other possible explanations:

1. If you were initializing the host id in your Arch systems, but they would have a different host id than the NixOS system, you would experience a problem moving the ZFS pool from Arch to NixOS.
2. If the host id was not being initialized in NixOS (i.e. it would be equal to zero), but it would be set correctly in your Arch systems, you would experience a problem moving from Arch to NixOS.
3. If the host id was not being initialized either in NixOS or your Arch systems, you would not experience a problem moving from Arch to NixOS or vice-versa. However, this way of working around the problem is severely discouraged because the host check is important to avoid ZFS pool corruption in certain scenarios.
4. If the host id was being initialized and set to the same value in both Arch and NixOS systems, you would not experience a problem moving from Arch to NixOS or vice-versa. This is what we want!

Where's what you can do to make sure Arch initializes the host id correctly:
1. The `/etc/hostid` file in your Arch systems must have exactly the same contents as the `/etc/hostid` file in NixOS. Specifically, it must be a binary file (not a hexadecimal string), with exactly 4 bytes and exactly the same contents as the one in NixOS. Note that NixOS sets `/etc/hostid` to be a symlink to a symlink to the real file - do not copy the symlinks themselves (as they may not point to anything that makes sense in Arch), you will need to copy the final target of the symlinks.
2. That `/etc/hostid` file must also be in the `/etc` directory inside Arch's initramfs (always! Even if you upgrade the kernel).
3. If you checked the above and it still doesn't work, try setting the host ID via a kernel parameter in your Arch system. Make sure to do the following:
    1. Go to your NixOS system and run the command `hostid`. This will output a host id in hexadecimal like `b06a2bf1`.
    2. Go to your Arch system and add the kernel parameter `spl.spl_hostid=0xb06a2bf1` to your boot loader configuration. Make sure to add the `0x` prefix before the host id, and of course, setting the same host id as what the `hostid` command returned in NixOS.
    3. The added kernel parameter must be persistent. Here are some tips for how to add it persistently to your boot loader: https://wiki.archlinux.org/index.php/kernel_parameters#Configuration

If it still doesn't work, we will need more information, specifically you will need to show me:

1. What the command `hostid` returns in NixOS
2. What the command `hostid` returns in your Arch systems
3. Inside NixOS, run `zdb -l /dev/sda1` (replace `/dev/sda1` by whatever partition your ZFS pool is stored in). This will output some information about your ZFS pool, including a line that starts with "hostid:" followed by the host id stored in the ZFS pool in decimal. I will need this number.
4. The same as in point 3, but do it inside the Arch system.
