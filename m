From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sun, 03 May 2020 00:53:57 +0000
Message-ID: <86470.rc419028309@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r419028309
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

@flokli Thanks for responding here.

I think we may be in the same boat.  I also basically understand what is going on.

> How would you like to see the comment being improved further?

There are three things in specific I'd like to see in a comment in the code (taken from https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418969608):

- Why is `dd` skipping the first 2048 sectors?  (If you're familiar with Linux at all, it is easy to guess that this is skipping the partition table in the image, but it would be nice to have this in a comment.  Otherwise, `2048` looks like a magic number.)
- The output of `dd` that we are passing to `mtool` actually contains two separate partitions.  Why it is safe to include both partitions in the thing we pass to mtool?  Is it documented somewhere that `mtool` will ignore the second partition?  (This is my main concern, and the main thing I'd like to see documented.  Although, like I said above, if it is too much work to confirm that `mtool` does the right thing here in all cases, I'd be fine with just a comment explaining that it appears to work, and a warning for people looking at this in the future that we are relying on this behavior.)
- A short comment about what `mtool` is doing.  I had never seen `mtool` before.  (This is the least important, and like you say, can be figured out from a quick google.  I don't think having a one-sentence comment here hurts though.)
