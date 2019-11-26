From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-iso9660-image: produce stable GPT disk GUID
Date: Tue, 26 Nov 2019 10:41:29 +0000
Message-ID: <74174.rc350663312@nixpkgs.nixlore.dev>
In-Reply-To: <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
References: <74174@nixpkgs.nixlore.dev> <74174.patch.be006eab1f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74174#discussion_r350663312
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
> @@ -117,15 +118,6 @@ xorriso="xorriso
>  
>  $xorriso -output $out/iso/$isoName
>  
> -if test -n "$usbBootable"; then

I'm not sure whether we can remove isohybrid. It could very well be that the parameters passed to `xorriso` are already sufficient, but from what I remember there were quite a few systems we needed to support. Make sure to test this on a UEFI machine, a legacy bios machine and an OSX machine. Or is there some other way to verify the change doesn't affect these systems?

If we're indeed removing this, we might as well remove the `usbBootable` options from `make-iso9660-image.nix`. Might be better to do this in a separate PR.
