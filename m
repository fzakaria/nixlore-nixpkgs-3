From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 09 Dec 2020 09:48:47 +0000
Message-ID: <63720.c741659749@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-741659749
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drewrisinger I tried your config, but it does not work for me. There is still no video card found by the X-Server. 

Did you have success with your config?

EDIT: I also manually compared the bcm2711-rpi-4-b.dtb from /boot/ with the ovelay file and found out that these are absolutely not compatible, the symbol names have changed. Also tried to manually make a new overlay but failed for now.

EDIT2: The reason for not matching overlay is that linuxPackages_rpi (see  https://github.com/NixOS/nixpkgs/blob/83cbad92d73216bb0d9187c56cce0b91f9121d5a/pkgs/os-specific/linux/kernel/linux-rpi.nix#L5) was not updated while the firmware was (see https://github.com/NixOS/nixpkgs/blob/4903ef48f9f9b1806b788b45b1227e02f37e23ee/pkgs/os-specific/linux/firmware/raspberrypi/default.nix#L5). I tried the overlay from the corresponding version, there the video card was found but than there is a core dump in the X server.
