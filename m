From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Fri, 11 Aug 2017 14:37:09 +0000
Message-ID: <24386.c321830984@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-321830984
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the way it works for me is that GRUB is able to mount encrypted filesystems - although I don't know if this extends to ZFS. In principle this has nothing to do with `/boot`, so what you could do is put a `crypto_keyfile.bin` which will unlock your ZFS drives on a partition that is in a LUKS device (could be separate) and have GRUB unlock that and then pass it to the kernel to decrypt your ZFS drives. That LUKS device could contain a tiny `ext4` filesystem, and GRUB will prompt for the password when it tries to read from it. In essence, this is a way to emulate a password protected `crypto_keyfile.bin`.

Alternatively, there may already be facilities in GRUB to handle password protected `crypto_keyfile.bin` files, so switching bootloader might solve your problems.
