From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sat, 18 Jul 2020 06:19:15 +0000
Message-ID: <63720.c660435457@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-660435457
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 30 MB firmware partition on the newer builds on hydra seems too small:

```
[root@nixos:/etc/nixos]# rm -rf /boot/kernel.img* /boot/initrd* /boot/old

[root@nixos:/etc/nixos]# nixos-rebuild boot
building Nix...
building the system configuration...
updating the boot generations directory...
cp: error writing '/boot/old/4vy7pb97ai65masnrrd44q1l8nyykf86-linux-4.19.118-1.20200601-Image.tmp.7898': No space left on device
warning: error(s) occurred while switching to the new configuration
```

I thought the aarch64 builder used to produce a 128 MB firmware partition? Was there a discussion about changing this somewhere?

(Edit) Ignore the accidental issue close, misclick on my part. Sorry for the notification.
