From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: 2017.11 -> 2018.03, cross fixes, Rock64 support
Date: Sat, 03 Mar 2018 21:11:08 +0000
Message-ID: <36232.rc172028859@nixpkgs.nixlore.dev>
In-Reply-To: <36232.patch.b2d77fe60468@nixpkgs.nixlore.dev>
References: <36232@nixpkgs.nixlore.dev> <36232.patch.b2d77fe60468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36232#discussion_r172028859
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -33,21 +33,26 @@ let
>          url = https://github.com/dezgeg/u-boot/commit/rpi-2017-11-patch2.patch;
>          sha256 = "0bbw0q027xvzvdxxvpzjajg4rm30a8mb7z74b6ma9q0l7y7bi0c4";
>        })
> -      (fetchpatch {
> -        url = https://github.com/dezgeg/u-boot/commit/pythonpath-2017-11.patch;
> -        sha256 = "162b2lglp307pzxsf9m7nnmzwxqd7xkwp5j85bm6bg1a38ngpl9v";
> -      })
> +      ./pythonpath-2018-01.patch

I uploaded these to:

https://github.com/dezgeg/u-boot/commit/pythonpath-2018-03.patch
https://github.com/dezgeg/u-boot/commit/extlinux-path-length-2018-03.patch

so we can keep using fetchpatch.
