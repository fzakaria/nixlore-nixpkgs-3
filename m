From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 14:20:17 +0000
Message-ID: <86470.rc418964409@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418964409
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86-efi/default.nix b/pkgs/tools/misc/memtest86-efi/default.nix
> @@ -22,19 +22,19 @@ stdenv.mkDerivation rec {
> [...]
>      #
> -    # The following command uses p7zip to extract the actual EFI app from the
> +    # The following uses dd and mcopy to extract the actual EFI app from the
>      # usb image so that it can be installed directly on the hard drive.
> -    7z x -o$TEMP/temp-efi-dirs $src/memtest86-usb.img
> -    7z x -o$TEMP/memtest86-files $TEMP/temp-efi-dirs/EFI\ System\ Partition.img
> -    cp -r $TEMP/memtest86-files/EFI/BOOT/* $out/
> +    dd if=$src/memtest86-usb.img of=$TEMP/ESP.img skip=2048

@emilazy From my perspective, this derivation that I've been maintaining was updated to use a combination of `dd` and `mtool`, but no documentation was added explaining how this works (or why it is safe skipping the first 2048 sectors, or why it is safe to include both partitions in the thing we pass to `mtool`, or the `C12A7328-F81F-11D2-BA4B-00A0C93EC93B` string in your diff).

If this doesn't "just work" when I go to update it, and there is no documentation explaining why it works this way, then the easiest thing for me to do is just revert it.

Also, I haven't followed the removal of `p7zip`, but it seems like somewhat of a stretch to call out its insecurity here?  The image memtest86 image here is considered trusted.  It should be safe to pass to p7zip.
