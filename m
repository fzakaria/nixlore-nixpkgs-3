From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run Grub2 on Apple Mac machines
Date: Wed, 25 Oct 2017 15:47:20 +0000
Message-ID: <30795.c339375896@nixpkgs.nixlore.dev>
In-Reply-To: <30795@nixpkgs.nixlore.dev>
References: <30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30795#issuecomment-339375896
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't, according to description:

``` If you turn this feature on, GRUB will install itself in a special location within efiSysMountPoint (namely EFI/boot/boot$arch.efi) which the firmwares are hardcoded to try first, regardless of NVRAM EFI variables.```

It looks like solution of this issue is done already. I will give it try asap.

///
Definitely this works well.

Mac completely ignores how EFI system variables are set. Grub2 should be always installed in EFI/boot/boot$arch.efi

Systemd-boot creates both EFI/boot/boot$arch.efi and /boot/EFI/systemd/systemd-bootx64.efi

Should we improve grub2 build the same way? Force it to create copy in EFI/boot/boot$arch.efi as fallback for Mac computers or computers with similar behavior?
