From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: add mechanism which lustrates all impurities from /
Date: Wed, 17 Aug 2016 13:07:21 +0000
Message-ID: <17784.c240405095@nixpkgs.nixlore.dev>
In-Reply-To: <17784@nixpkgs.nixlore.dev>
References: <17784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17784#issuecomment-240405095
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Other distro" ⇒ "NixOS" conversion is also easily reversible by booting on a key:

```
$ mkdir root
$ mount /dev/sdaX root
$ mkdir root/nixos-root
$ mv -v root/* root/nixos-root/
$ mv -v root/nixos-root/old-root/* root/
$ mv -v root/boot.bak root/boot  # We had renamed this by hand earlier
$ umount root
$ reboot
```

I've just tested it with Ubuntu.  This should work with GRUB where the old distro has a similar GRUB setup to NixOS (config in `/boot/grub/grub.cfg`).  Different bootloaders might require a bit more hackery.
