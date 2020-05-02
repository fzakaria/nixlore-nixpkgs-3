From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 15:10:54 +0000
Message-ID: <86470.rc418969608@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418969608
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

@emilazy I'd really appreciate it if you could send a PR documenting this.

> I'm not exactly sure what needs documenting here 

You say this, but then you go ahead and answer all my questions :-)

The things I'd like documented as a comment in the derivation are the following:

- Why is `dd` skipping the first 2048 sectors?  (From your comment it appears that this is the partition table.)
- Why it is safe to include both partitions in the thing we pass to mtool?  Is it documented somewhere that `mtool` will ignore the second parition?  (It's okay if it is not, but it would be nice as a warning comment in that case.)
- A short comment about what `mtool` is doing.  I had never seen `mtool` before.  (Although from your comment it seems like `mtool` is quite helpful, and it is something I should be familiar with.)

Next time I go to update `memtest86-efi`, if the above are not documented and updating `memtest86-efi` doesn't work for some reason (and I can't easily figure this out), then I am likely to just revert.

Unless, of course, one of you guys want to take over maintainership of `memtest86-efi`.  I'd happily pass this on to someone else.
