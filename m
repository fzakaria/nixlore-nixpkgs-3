From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot sets efivar LoaderEntryDefault, which overrides default in /boot/loader/loader.conf
Date: Sun, 05 Aug 2018 20:00:40 +0000
Message-ID: <28445.c410544039@nixpkgs.nixlore.dev>
In-Reply-To: <28445@nixpkgs.nixlore.dev>
References: <28445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28445#issuecomment-410544039
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second thought, this does not look like a NixOS issue: since it was not NixOS that set the EFI variables, it is not NixOS' concern to remove them.

I think it should be enough to document this problem and its solution in NixOS manual.

Here is the user-friendly solution that I've found.

To remove `LoaderEntryDefault-[...]` variable, press `d` key twice on a new entry in the boot menu (to set and unset it as the default).

To remove `LoaderConfigTimeout-[...]` variable, press `Shift`+`t` enough times to set the timeout to `0`, plus one more time.

*Update*: on a third thought, since `nixos-install` installs `systemd-boot`, in an imperatively managed system I would expect it to also set or unset the relevant EFI variables correctly.  However, the same applies then to `nixos-update` when `systemd-boot` is enabled in the configuration, but it is less clear if `nixos-update` should modify the EFI variable if the configuration changes (`nixos-rebuild switch --rollback` would not work).  This issue seems to be similar to "correctly" managing mutable user accounts declaratively...  I do not have a clear idea yet how I would like it to work.
