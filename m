From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs: 0.4.23 -> 0.5.0
Date: Thu, 07 May 2020 14:27:22 +0000
Message-ID: <86242.rc421547933@nixpkgs.nixlore.dev>
In-Reply-To: <86242.rc421373190@nixpkgs.nixlore.dev>
References: <86242@nixpkgs.nixlore.dev> <86242.rc421373190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86242#discussion_r421547933
X-GitHub-Login: Mic92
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

I patched the shebang instead. Than the script works just fine.
