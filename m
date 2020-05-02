From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 14:31:55 +0000
Message-ID: <86470.rc418965599@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418965599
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

> how this works

I'm not exactly sure what needs documenting here – just what the `mtools` utilities do? They're equivalents to DOS directory manipulation utilities that operate on FAT disk images. They're quite commonly used (in my anecdotal experience) for manipulating FAT-32/EFI system partition images in a way that doesn't require root (for `mount`).

> why it is safe to include both partitions in the thing we pass to `mtool`

I agree this is pretty gross, but in general garbage past the end of a filesystem image (such as another filesystem entirely) is going to be ignored, because filesystems have no reason to access data beyond their own extent (otherwise partitioning wouldn't really work in the first place).

> why it is safe skipping the first 2048 sectors

The initial sectors are the partition table, not the filesystem itself; 2048 sectors is listed as the starting position for the filesystem in the partition table (which is the "usual" starting position for the first partition on a GPT disk, though there's of course no hard guarantees).

> or the `C12A7328-F81F-11D2-BA4B-00A0C93EC93B` string in your diff

It's the GUID for an EFI system partition, which is where firmware expects to find the relevant `/EFI` files. The comment was meant to document this, but I agree it's not very clear if you don't know GPT assigns a partition type identifier for ESPs.

> If this doesn't "just work" when I go to update it, and there is no documentation explaining why it works this way, then the easiest thing for me to do is just revert it.

I agree that documentation would be good and hardcoding magic numbers here isn't ideal, and I'm happy to submit a PR making this more (self-)documenting if I can understand your concerns better, but it's a lot easier for everyone if you try to work productively with other contributors to come up with a solution from the get-go rather than just threatening to revert...
