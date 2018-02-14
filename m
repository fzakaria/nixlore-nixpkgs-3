From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Wed, 14 Feb 2018 01:08:52 +0000
Message-ID: <34791.rc168052950@nixpkgs.nixlore.dev>
In-Reply-To: <34791.patch.c1e79039f0db@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev> <34791.patch.c1e79039f0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#discussion_r168052950
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -6,7 +6,9 @@ let
>  
>    inherit (config.boot) kernelPatches;
>  
> -  inherit (config.boot.kernelPackages) kernel;
> +  kernel =  config.boot.kernelPackages.kernel.override {
> +    inherit (config.boot.kernel) features;
> +  };

this override doesn't work at all. besides, it's ugly.
it should be overridden in `boot.kernelPackages`, a few lines down.
I'm currently running a build for that.
