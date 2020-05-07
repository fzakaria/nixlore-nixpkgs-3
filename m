From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Thu, 07 May 2020 13:30:52 +0000
Message-ID: <86242.rc421504955@nixpkgs.nixlore.dev>
In-Reply-To: <86242.rc421373190@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev> <86242.rc421373190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#discussion_r421504955
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -2,21 +2,26 @@
> [...]
>  buildGoModule rec {
>    pname = "ipfs";
> -  version = "0.4.23";
> +  version = "0.5.0";
>    rev = "v${version}";
>  
> +  buildPhase = ''
> +    sed -i 'd#\$(d)/preload.sh > $@#' plugin/loader/Rules.mk

Without removing this, the build process fails, claiming that the preload.sh file doesn't exist (despite the fact that inserting a stat or ls just before shows it perfectly). After several hours of bashing my head against this very strange issue, I tried removing it, and found that it compiled just fine without it.
