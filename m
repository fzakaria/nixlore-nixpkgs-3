From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 15:43:19 +0000
Message-ID: <86470.rc418973309@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418973309
X-GitHub-Login: emilazy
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

Unfortunately, your continued insistence that you will unilaterally revert others' changes unless other people do work ahead of time to your precise satisfaction makes me reluctant to invest further effort into contributing to this package, especially as I don't personally use it. I hope my patch and explanations can be useful in making the derivation more future-proof and well-documented, and hereby release them under the [CC0 1.0 Universal Public Domain Dedication](https://creativecommons.org/publicdomain/zero/1.0/) for the benefit of anyone who wants to use them, but regret that I was unable to convince you to adopt a more collaborative approach to maintenance.
