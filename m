From: "aeosynth" <aeosynth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install compiling drivers for hours
Date: Fri, 24 Jun 2016 19:01:04 +0000
Message-ID: <16367.c228432640@nixpkgs.nixlore.dev>
In-Reply-To: <16367@nixpkgs.nixlore.dev>
References: <16367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16367#issuecomment-228432640
X-GitHub-Login: aeosynth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

will test once https://nixos.org/channels/nixos-unstable/ updates

@domenkozar 

```
$ fdisk /dev/sda # (or whatever device you want to install on)
$ mkfs.ext4 /dev/sda1
$ mount /dev/sda1 /mnt
$ nixos-generate-config --root /mnt
$ nano /mnt/etc/nixos/configuration.nix
$ nixos-install # install canceled here
```
