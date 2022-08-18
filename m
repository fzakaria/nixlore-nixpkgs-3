From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Thu, 18 Aug 2022 11:51:30 +0000
Message-ID: <28445.c1219398460@nixpkgs.nixlore.dev>
In-Reply-To: <28445@nixpkgs.nixlore.dev>
References: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445#issuecomment-1219398460
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here.
I'd expect `nixos-rebuild {boot,switch}` to call `bootctl set-default` to override that EFI var. But it doesn't.
So once you accidentally set some entry as default in EFI var. There's no easy way to revert that.
