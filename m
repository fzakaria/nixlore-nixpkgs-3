From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: add support for proprietary nvidia video driver
Date: Thu, 27 Apr 2017 19:47:33 +0000
Message-ID: <25276.rc113786181@nixpkgs.nixlore.dev>
In-Reply-To: <25276.patch.a3e9bc1c6d23@nixpkgs.nixlore.dev>
References: <25276@nixpkgs.nixlore.dev> <25276.patch.a3e9bc1c6d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25276#discussion_r113786181
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -59,7 +59,12 @@ let
>                     ]
>                else [ (fetchurl {
>                        url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel_4.10.patch?h=packages/nvidia;  sha256 = "0zhpx3baq2pca2pmz1af5cp2nzjxjx0j9w5xrdy204mnv3v2708z";
> -                     }) ];
> +                     })
> +                     (optional (kernel.features.grsecurity or false) (fetchurl {

`optional` expands to a singleton list so you'd ideally append it to the `patches` list; as it is, it creates a list-of-lists.
