From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Fri, 21 Jul 2023 06:03:54 +0000
Message-ID: <74281.c1645027302@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1645027302
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@someplaceguy

> Assuming I have a ZFS pool that can be unlocked in stage 2 and I add the corresponding LUKS devices to /etc/crypttab like you say, does systemd-cryptsetup-generator automatically add the proper LUKS unlocking dependencies to the zfs-import-<poolname>.service unit that runs when booting? (I'm guessing it doesn't, since systemd is probably not aware of ZFS?)

The generator doesn't know anything about ZFS so no, it won't do that. However, [this PR](https://github.com/NixOS/nixpkgs/pull/227208) fixes that by adding `After=cryptsetup.target` to ZFS import services. Unfortunately that's not merged yet.

> If I have a ZFS pool that contains the root filesystem, judging by your comment I'm assuming that adding its devices to /etc/crypttab wouldn't be useful because the root filesystem needs to be mounted in stage 1, right?

Right. Can't mount stage 2 before stage 2 :P

> Also, in the same scenario as the point above, I'm assuming that even when using systemd in initrd, if one of the redundant LUKS devices in the ZFS pool with the root filesystem fails to unlock (e.g. because the disk is missing or malfunctioning) then the boot process would still fail even though the ZFS pool would still work fine (although in "degraded" mode) if the boot process were to continue with the missing LUKS device?

NixOS actually does try to import a pool degraded after 60 seconds. So if some disks don't appear it still imports degraded.
