From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sat, 16 May 2020 10:43:33 +0000
Message-ID: <82455.c629626068@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-629626068
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raspberry Pi B failing to display anything past `Starting Kernel` here on a LG TV. The above suggested image did not work. Tried multiple HDMI cables, to no avail.

Steps:

- download latest 20.03 img as of today from Hydra
- `diskutil list`, `diskutil unmountdisk disk5`
- `sudo dd if=nixos-sd-image-20.03.1879.91cdcf31357-aarch64-linux.img of=/dev/rdisk5 bs=1m`
- `diskutil eject disk5`
- mount root fs on another machine able to mount ext4 RW (I'm on macOS, so I used a linux VM and passed the USB card reader to VMware Fusion)
- `mkdir /mnt/path/home/nixos/.ssh && chmod 700 /mnt/path/home/nixos/.ssh`
- added my pubkeys to `/mnt/path/home/nixos/.ssh/authorized_keys` and `chmod 600  /mnt/path/home/nixos/.ssh/authorized_keys`
- boot sd card on Pi while plugged via ethernet, wait ~1min
- find IP via router's dhcp client table (alternatively, scan with `nmap` for closed but unfiltered port 22)
- blindly press enter a couple of times, then `sudo systemctl start sshd`
- wait a bit, then attempt `ssh nixos@<ip>`

It's supposed to be a headless system ultimately, so not too bothersome, but typing thinks blindly when you're unfamiliar with nix can leave one dumbfounded (I ventured the default auto-login user was root so missed `sudo`)
