From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update nvidia legacy 340 to work with 4.9 and 4.10 kernels
Date: Sun, 16 Apr 2017 19:58:49 +0000
Message-ID: <24694.rc111690968@nixpkgs.nixlore.dev>
In-Reply-To: <24694.rc111690958@nixpkgs.nixlore.dev>
References: <24694@nixpkgs.nixlore.dev> <24694.rc111690958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24694#discussion_r111690968
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -43,8 +43,20 @@ let
> [...]
> +                     (fetchurl {
> +                         url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/4.10.0_kernel.patch?h=packages/nvidia-340xx;
> +                         sha256 = "08k2phr9kawg6a3v88d4zkj7gdlih29gm5a1gmhpgmvd926k0z5l";
> +                     })
> +                         # from https://git.archlinux.org/svntogit/packages.git/plain/trunk/fs52243.patch?h=packages/nvidia-340xx
> +                         # with datestamps removed
> +                     ./fs52243.patch
> +                   ]

The patch failed to apply otherwise - it couldn't find the matching file because nixos resets datestamps.

EDIT: Otherwise I would've used the patch directly from Arch
