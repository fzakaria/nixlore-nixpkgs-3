From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Sun, 08 Aug 2021 13:22:43 +0000
Message-ID: <53901.c894797193@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-894797193
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been meaning to implement an alternative to this myself for a while but I finally got round to it. This completely replaces the configuration file approach with unified kernel images.

https://github.com/frogamic/nix-machines/tree/main/modules/systemd-secure-boot

Some caveats:
* signing is not optional in this script, though `sign_if_not_signed` could easily be replaced with different behavior if signing is not enabled, sticking with unified images by default for `systemd-boot`
* doesn't sign memtest
* doesn't sign fwupd bootloader as used for platform firmware updates
* Leaves behind all the old initrd/bzimage files in `EFI/Nixos`, should the eventual script nuke these every time on the off-chance they exist?

Some thoughts I had while doing it:
* Could the unified image be built as a nix derivation instead? Probably in the `extraSystemBuildCmds` since not all boot methods need it?
  * What happens in that case if a generation doesn't have the unified image? is it just skipped?
* Should secureboot be a configuration option on the same level as `systemd-boot` rather than inside it so all boot methods could share it as an option, and any other efi binaries (eg `fwupdx64.efi`) would use it too?
  * can you even sign your own grub efi like you can with systemd-boot? I never looked into it at all
