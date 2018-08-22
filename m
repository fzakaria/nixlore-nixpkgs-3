From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install NixOS with systemd-boot
Date: Wed, 22 Aug 2018 08:46:02 +0000
Message-ID: <45032.c414959380@nixpkgs.nixlore.dev>
In-Reply-To: <45032@nixpkgs.nixlore.dev>
References: <45032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45032#issuecomment-414959380
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... I've had that happen to me.

First run `find /mnt/boot`, so we can see if systemd-boot was copied to the ESP. Next, use `efibootmgr` (which you can install from the live ISO/USB) to check your boot entries and change it so it boots systemd-boot by default. The Gentoo Linux [documentation](https://wiki.gentoo.org/wiki/Efibootmgr) may help you with `efibootmgr`.
