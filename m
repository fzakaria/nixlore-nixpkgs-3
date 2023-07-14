From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Fri, 14 Jul 2023 19:16:30 +0000
Message-ID: <74281.c1636303812@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1636303812
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Thanks for the insight. I wasn't aware of the different booting procedure with `boot.initrd.systemd.enable = true`, so I have a few questions about using systemd in initrd that I was hoping you could answer:

1. Assuming I have a ZFS pool that can be unlocked in stage 2 and I add the corresponding LUKS devices to `/etc/crypttab` like you say, does `systemd-cryptsetup-generator` automatically add the proper LUKS unlocking dependencies to the `zfs-import-<poolname>.service` unit that runs when booting? (I'm guessing it doesn't, since systemd is probably not aware of ZFS?)

2. If I have a ZFS pool that contains the root filesystem, judging by your comment I'm assuming that adding its devices to `/etc/crypttab` wouldn't be useful because the root filesystem needs to be mounted in stage 1, right?

3. Also, in the same scenario as the point above, I'm assuming that even when using systemd in initrd, if one of the redundant LUKS devices in the ZFS pool with the root filesystem fails to unlock (e.g. because the disk is missing or malfunctioning) then the boot process would still fail even though the ZFS pool would still work fine (although in "degraded" mode) if the boot process were to continue with the missing LUKS device?
