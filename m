From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 16:57:17 +0000
Message-ID: <72970.c1126978409@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126978409
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /dev/md127p1
> I'm not sure bcachefs supports another RAID(?) device in this string to begin with. What is this device?

It's a RAID5 MD device with 3 8TB HDDs that I use as the background target. I used MD because bcachefs doesn't seem to have RAID5 support yet. I have no issues when setting it up and I can mount it manually with no issue. It's only at boot time when systemd times out.

> @Slabity Are you having any other issues than just timeout on load? from your comment and log message it doesn't seem like your unit is having trouble with the device string but rather timing out due to having to walk the full journal, Have you tried adding x-systemd.device-timeout=? I've got mine set to 2min (for worse case after improper shutdown) for a 12TB array.

Is walking the journal part of fsck? If so, I don't think it's getting to that yet. When the timeout occurs it ends up dropping me into an emergency shell. From there I check `journalctl -xb` and see the following:

```
May 14 23:35:40 nixos systemd[1]: dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.device: Job dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.device timed out.
May 14 23:35:40 nixos systemd[1]: Timed out waiting for device /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1.
Subject: Unit dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.device has failed
Defined-By: systemd
Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

Unit dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.device has failed

The result is RESULT
May 14 23:35:40 nixos systemd[1]: Dependency failed for File System Check on /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1.
Subject: Unit systemd-fsck@dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.service has failed
Defined-By: systemd
Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel

Unit systemd-fsck@dev-nvme1n1p1:-dev-nvme2n1p1:-dev-md127p1.service has failed

The result is RESULT
```

Which I believe means it's not even getting to the `fsck` checks because it's not finding the device. 

I can also confirm earlier in the logs that md127 is seen and exists, so I'm confident I have my MD modules setup correctly and all 3 devices exist at the time. Once I'm in the emergency shell I can run the following and it mounts instantly:

`mount -t bcachefs /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1 /data`

I will try playing with different options, but I'm a little confused how this is working for anyone at all. According to the systemd issue linked, it doesn't support multiple devices yet and some workaround with a custom mount service is required. Unfortunately I have no idea what a service file for that would even look like.
