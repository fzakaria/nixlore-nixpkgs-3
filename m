From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 21:44:19 +0000
Message-ID: <86470.rc419011734@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r419011734
X-GitHub-Login: flokli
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

@cdepillabout p7zip has been marked as insecure, so it can't be used anymore in a build, also not if the extracted contents are "known"/trusted.

Googling `mtools` ("a collection of utilities to access MS-DOS disks from GNU and Unix without mounting them"), plus the comment above ("# The following uses dd and mcopy to extract the actual EFI app from the usb image so that it can be installed directly on the hard drive.") was enough for me to understand what was going on - 7zip is able to extract from fat filesystems images (which this package made use of before), this was replaced by using `mtools` to extract the partition contents (image minus partition table) of that image.

How would you like to see the comment being improved further?
