From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nofail option breaks remounting changed filesystems
Date: Thu, 28 Dec 2023 23:44:53 +0000
Message-ID: <31260.c1871627911@nixpkgs.nixlore.dev>
In-Reply-To: <31260@nixpkgs.nixlore.dev>
References: <31260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31260#issuecomment-1871627911
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me the nofail option isn't observed at all. The machine fails to boot up if I remove the USB SSD.

I just set up a fresh system and have multiple optional disks configured with `nofail` and this is respected during boot and shows up in journalctl as:
```
Dez 29 00:39:16 servnix stage-1-init: [Thu Dec 28 23:39:08 UTC 2023] Device /dev/disk/by-uuid/334f416d-cdb6-493f-adbc-3ff33e688690 does not exist >
Dez 29 00:39:16 servnix stage-1-init: [Thu Dec 28 23:39:08 UTC 2023] Device /dev/disk/by-uuid/498cbd1a-9606-40b4-9180-9581b9c34340 does not exist >
Dez 29 00:39:16 servnix stage-1-init: [Thu Dec 28 23:39:08 UTC 2023] Device /dev/disk/by-uuid/8288607c-34aa-45de-8631-5cabc8d58b61 does not exist >
```

HOWEVER, when switching to a changed configuration, this (at least initially) fails because it tries to start the mount units of the non-existing drives, which fails:
```
Failed to open /nix/store/5rrvr6b780h8lz4msgy7wpm1sarh0q5b-nixos-system-servnix-23.11.2217.d02d818f22c7/etc/systemd/system/mnt-media-4tb.mount: No such file or directory at /nix/store/5rrvr6b780h8lz4msgy7wpm1sarh0q5b-nixos-system-servnix-23.11.2217.d02d818f22c7/bin/switch-to-configuration line 219.
starting the following units: mnt-media-4tb.mount
A dependency job for mnt-media-4tb.mount failed. See 'journalctl -xe' for details.
warning: error(s) occurred while switching to the new configuration
```

I cannot reproduce this issue though, so it might have something to do with the initial switch or so? After a reboot, switching to new configurations works fine.
