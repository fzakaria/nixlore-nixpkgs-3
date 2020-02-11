From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 10:16:12 +0000
Message-ID: <79771.rc377543529@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377525796@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377525796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377543529
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -2,10 +2,20 @@
> [...]
> +, buildEnv, libibmad, libibumad, pmix, ucx
>  # enable internal X11 support via libssh2
>  , enableX11 ? true
>  }:
>  
> +let
> +
> +  ofed = buildEnv {

thought that too, but it didn't work for some reason. will test it again.
