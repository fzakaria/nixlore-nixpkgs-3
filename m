From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 Support
Date: Thu, 10 Jan 2019 19:08:50 +0000
Message-ID: <22014.c453215955@nixpkgs.nixlore.dev>
In-Reply-To: <22014@nixpkgs.nixlore.dev>
References: <22014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-453215955
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm willing to assume that none of that is required for USB boot, that the main issue is with u-boot and "unable to get device descriptor (error -110)", which might be intermittent with your setup. In my experience, simply using `dd` with the sd_image on a USB device is enough once the USB drive is known to work without issues with the current u-boot (or alternatively using a u-boot with the regression reverted).

Additionally, you should keep only the ext4 partition marked as bootable in a setup where you don't keep kernels and initrds in the FAT /boot partition. This is used by u-boot, once started, to determine whether it can or not look into that partition to find the files it will read to boot (here the extlinux config files).
