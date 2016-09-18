From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 15:24:17 +0000
Message-ID: <18731.c247853965@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-247853965
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do also wonder if we should set the default EFP mountpoint to `/boot/efi` rather than `/boot` since GRUB puts stuff in `/boot` that don't need to be on the EFP.

There's some discussion about this here: https://bbs.archlinux.org/viewtopic.php?id=175376

That's also the default on Ubuntu: `/dev/sda1 on /boot/efi type vfat (rw,relatime,fmask=0077,dmask=0077,codepage=437,iocharset=iso8859-1,shortname=mixed,errors=remount-ro)`
