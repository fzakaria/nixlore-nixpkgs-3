From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Tue, 30 Jan 2018 03:31:34 +0000
Message-ID: <34351.rc164633080@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc164481367@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc164481367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r164633080
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -27,8 +35,13 @@
>                         hostPlatform != stdenv.buildPlatform
>  , extraMeta ? {}
>  , hostPlatform
> +
> +# easy overrides to hostPlatform.platform members
> +, autoModules ? hostPlatform.platform.kernelAutoModules

I am not sure what motivates setting the autoModules to true, is it x86 only ?
I would favor changing this (if need be) in a follow up PR just to be safe as this one is already kinda touchy.
