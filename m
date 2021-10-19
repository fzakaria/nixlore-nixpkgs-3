From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both efiInstallAsRemovable and canTouchEfiVariables
Date: Tue, 19 Oct 2021 08:58:50 +0000
Message-ID: <62585.c946505717@nixpkgs.nixlore.dev>
In-Reply-To: <62585@nixpkgs.nixlore.dev>
References: <62585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62585#issuecomment-946505717
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> boot.loader.grub.efiInstallAsRemovable = true;
> boot.loader.efi.canTouchEfiVariables = true;
> ```
> 
> You'll get the following error when you run `nixos-rebuild`:
> 
> ```
> Failed assertions:
> - If you wish to to use boot.loader.grub.efiInstallAsRemovable, then turn off boot.loader.efi.canTouchEfiVariables
> ```

Yes, I ran into this, but what I expected turning both of these options on is not:
 
> * Install grub to `/boot/efi/EFI/NixOS-boot-efi`, setting a EFI boot entry to point to the `grubx64.efi` therein, _and_
> 
> * Install grub directly to `/boot/efi/EFI/Boot/bootx64.efi`.

But:

* Install grub directly to `/boot/efi/EFI/Boot/bootx64.efi`.
* Make sure a boot option exists in the EFI variables for it. I'm just assuming that it's possible.

I'm not sure which is a better solution. Perhaps let the user decide somehow?
