From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.useOSProber doesn't seem to work.
Date: Fri, 17 Mar 2017 16:32:54 +0000
Message-ID: <23958.c287404503@nixpkgs.nixlore.dev>
In-Reply-To: <23958@nixpkgs.nixlore.dev>
References: <23958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23958#issuecomment-287404503
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to come down to my system using EFI grub and `$grub` variable not being set in https://github.com/NixOS/nixpkgs/blob/427edf1e5d677795d20ebd8c8729a5f1bee20c96/nixos/modules/system/boot/loader/grub/install-grub.pl#L448 Switching that over to `$grubEfi` seems to fix the issue and the menu entries get updated.
