From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Fri, 21 Jul 2023 21:51:43 +0000
Message-ID: <74281.c1646272631@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-1646272631
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so if I understand you correctly, then this issue can be worked around completely if you do all of the following steps:

1. You set `boot.initrd.systemd.enable = true`.
2. You set `boot.initrd.luks.devices.<name>.crypttabExtraOpts = ["nofail"]` for those LUKS devices that are not strictly required to be unlocked for the boot to proceed, either because they don't contain the root filesystem, or because even though they contain the root filesystem, the filesystem can still be mounted if the LUKS device is missing (e.g. LUKS devices used in RAID-1 / RAID-5 systems or analogous btrfs / ZFS pools).
3. Either you're not a ZFS user or PR #227208 is merged, so that ZFS pools can be imported correctly when using systemd in initrd.

Furthermore, you can optionally create `environment.etc."crypttab"` manually instead of using `boot.initrd.luks.devices` for those LUKS devices that are not needed for the root filesystem.

I assume the latter would allow the boot process to (potentially) finish more quickly, because LUKS device opening/unlocking can start/run in parallel during boot, due to the unlocking being split into separate units in systemd.

Thanks @ElvishJerricco, this is awesome.
