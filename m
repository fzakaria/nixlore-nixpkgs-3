From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Manual is wrong. How to install?
Date: Thu, 07 Feb 2019 14:23:56 +0000
Message-ID: <55332.c461439360@nixpkgs.nixlore.dev>
In-Reply-To: <55332@nixpkgs.nixlore.dev>
References: <55332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55332#issuecomment-461439360
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no `/sys/firmware/efi` and `boot.loader.systemd-boot.enable` was not generated, then you have probably booted the installer in BIOS mode. `boot.loader.efi.canTouchEfiVariables` will have no effect because EFI variables do not exist in this mode. To boot in EFI mode, you can try one of these:
- after powering on, press a key to choose the boot device (some motherboards show two entries for the installer, one BIOS and one EFI)
- enter system setup and disable BIOS boot, legacy boot, legacy boot compatibility etc.
- wipe BIOS boot record on the installer: ` dd if=/dev/zero of=/dev/_?_ bs=446 count=1`: https://unix.stackexchange.com/a/71390/182445
