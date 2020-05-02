From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: replace p7zip with mtools
Date: Sat, 02 May 2020 16:08:07 +0000
Message-ID: <86470.rc418976190@nixpkgs.nixlore.dev>
In-Reply-To: <86470.rc418795773@nixpkgs.nixlore.dev>
References: <86470@nixpkgs.nixlore.dev> <86470.rc418795773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418976190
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

@emilazy I'm sorry to have put you off in this way.  I'm guessing it was mostly from the comments about possibly reverting the changes in this PR.  I wanted to make it clear that it was a possibility if I had trouble when updating memtest86-efi in the future, but I didn't intend to threaten you (or @ajs124).  I appologize for this.

I do appreciate your explanations above, especially https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418965599.

I hope you can understand that having good comments in the code is a very important part of the maintainer-ship in nixpkgs.  It makes it possible for people to help with things even if they are not super familiar with the derivation in question.

----------------------------------

Also, maybe I didn't make this completely clear above, but I would _definitely_ prefer not to revert this.  However, without the three things from https://github.com/NixOS/nixpkgs/pull/86470#discussion_r418969608 commented clearly in the code, I'm not confident I would be easily able to fix any problems with this derivation in the future.

If updating to a new version of memtest86-efi went smoothly, everything would probably be fine, but if it didn't, I'm not sure how I'd solve the problem.  The first thing I'd probably try is reverting this PR (although if p7zip is no longer in nixpkgs, I imagine I'd have to revert even further back, before I was using p7zip).

_edit_: I should also add that `memtest86-efi` gets updated pretty rarely--maybe once every couple of months.  So there is really no time-pressure for send a PR adding documentation.
