From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck and mount systemd units fail on multidevice bcachefs filesystem
Date: Sun, 15 May 2022 17:36:08 +0000
Message-ID: <72970.c1126984230@nixpkgs.nixlore.dev>
In-Reply-To: <72970@nixpkgs.nixlore.dev>
References: <72970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72970#issuecomment-1126984230
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@firestack  - Thanks, but I'm pretty sure it is not the raid device or bcachefs taking too long. This is specifically systemd being unable to find the device.

I can run `sudo systemctl start data.mount` after logging in and it still will timeout with the same `Timed out waiting for device /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1` error. On the other hand I can run `sudo mount -t bcachefs /dev/nvme1n1p1:/dev/nvme2n1p1:/dev/md127p1 /data` and it will mount in 2 seconds.

It looks like we do something special in stage-1 by manually splitting the devices to get them to work. I'm not sure we do that in stage-2 or when creating the mount service or wherever this is happening.
