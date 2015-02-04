From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Wed, 04 Feb 2015 20:56:12 +0000
Message-ID: <6132.c72937062@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-72937062
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean to add it into the configuration.nix in the iso, before I
transform it to make it bootable with UEFI?

2015-02-04 20:42 GMT+01:00 Edward Tjörnhammar notifications@github.com:

> Can you try adding:
> 
> boot.kernelPackages = pkgs.linuxPackages_3_18;
> nixpkgs.config.packageOverrides = pkgs:
>   { linux_3_18 = pkgs.linux_3_18.override {
>       extraConfig =
>         ''
>           SONY_LAPTOP y
>         '';
>     };
>   };
> 
> To your configuration.nix.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-72923884.
