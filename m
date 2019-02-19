From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] all-packages.nix: move defaults to package files continues^2
Date: Tue, 19 Feb 2019 05:31:17 +0000
Message-ID: <56026.rc257894834@nixpkgs.nixlore.dev>
In-Reply-To: <56026.patch.40cde4d5d7a3@nixpkgs.nixlore.dev>
References: <56026@nixpkgs.nixlore.dev> <56026.patch.40cde4d5d7a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56026#discussion_r257894834
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcmciautils/default.nix b/pkgs/os-specific/linux/pcmciautils/default.nix
> @@ -1,10 +1,9 @@
> [...]
>  , sysfsutils, kmod, udev
> -, firmware # Special pcmcia cards.
> -, config   # Special hardware (map memory & port & irq)
> -, lib      # used to generate postInstall script.
> -}:
> +, firmware   ? config.pcmciaUtils.firmware or [] # Special pcmcia cards.
> +, configOpts ? config.pcmciaUtils.config or null # Special hardware (map memory & port & irq)
> +}:                   # used to generate postInstall script.

I wonder how to find out how many users will be hit by such an incompatible rename.
