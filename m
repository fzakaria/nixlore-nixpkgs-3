From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Sat, 04 Aug 2018 16:49:11 +0000
Message-ID: <28445.c410462363@nixpkgs.nixlore.dev>
In-Reply-To: <28445@nixpkgs.nixlore.dev>
References: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445#issuecomment-410462363
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reinstalling Ubuntu 18.04.1 on another partition, my `systemd-boot` stopped showing the boot menu unless I press some key on startup.  Running `nixos-install` from a USB drive with a copy of the contents of a recent installation image of NixOS 18.03 did not help.

I managed to solve the problem by removing the EFI variable using special keyboard keys when in `systemd-boot` menu.  Here are my question and solution [on Unix.SE](https://unix.stackexchange.com/q/459389).

I found it strange that I could not recover my usual `systemd-boot` configuration neither from within NixOS, nor by re-installing NixOS.
