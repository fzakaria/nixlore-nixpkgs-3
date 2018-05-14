From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes grub splashImage documentation + implementation
Date: Mon, 14 May 2018 00:10:14 +0000
Message-ID: <40462.rc187817924@nixpkgs.nixlore.dev>
In-Reply-To: <40462.patch.0ccfe14e2577@nixpkgs.nixlore.dev>
References: <40462@nixpkgs.nixlore.dev> <40462.patch.0ccfe14e2577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40462#discussion_r187817924
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -299,12 +299,16 @@ sub GrubFs {
>          copy $font, "$bootPath/converted-font.pf2" or die "cannot copy $font to $bootPath\n";
>      }
>      if ($splashImage) {
> -        # FIXME: GRUB 1.97 doesn't resize the background image if it

Before anyone asks, this comment has been "wrong" for a while.

GRUB 1.97 may still not resize the background image, but GRUB 2.02 does!
