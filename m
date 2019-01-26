From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Sat, 26 Jan 2019 17:33:20 +0000
Message-ID: <54625.rc251206505@nixpkgs.nixlore.dev>
In-Reply-To: <54625.r196795591@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.r196795591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r251206505
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -16,15 +16,15 @@ let
>  
>    efiSystemsBuild = {
>      "i686-linux".target = "i386";
> -    "x86_64-linux".target = "x86_64";
> +    "x86_64-linux".target = if config boot.loader.force32Bit then "i386" else "x86_64";

I don't think this is valid Nix, config is not in scope, and even if it were, it's not a function, and even if it was a function, you can't access the NixOS config from the nixpkgs config.
