From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raspberrypi-bootloader: support new firmware partition concept
Date: Fri, 14 Oct 2022 04:50:07 +0000
Message-ID: <67902.c1278479924@nixpkgs.nixlore.dev>
In-Reply-To: <67902@nixpkgs.nixlore.dev>
References: <67902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67902#issuecomment-1278479924
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR would allow the existing Raspberry Pi firmware updating support present in nixpkgs to be used with the new (since mid-2019) SD image partition organization. Enabling `boot.loader.raspberryPi` will cause your firmware to be updated to latest version when the system is rebuilt.

The problem that @samueldr refers to above is that firmware updating shouldn't be tied to rebuilding the system. Rebuilding doesn't update the BIOS on x86, so it shouldn't update the firmware on the Raspberry Pi. The biggest practical disadvantage of doing so is that there is no easy way to rollback the firmware update if it breaks something.

I agree with this in principle, but in practice it is often useful to ensure the firmware is from the version of nixpkgs used to build the current system. This avoids differences between updating an existing system and flashing a fresh SD card image. It is also very useful to be able to specify the contents of `config.txt` as part of the NixOS config.

This module may better belong outside nixpkgs, perhaps in nixos-hardware.
