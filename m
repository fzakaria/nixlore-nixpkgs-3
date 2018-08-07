From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Tue, 07 Aug 2018 00:24:05 +0000
Message-ID: <44583.rc208066075@nixpkgs.nixlore.dev>
In-Reply-To: <44583.patch.6c60a1478908@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev> <44583.patch.6c60a1478908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#discussion_r208066075
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/paxctl/default.nix b/pkgs/os-specific/linux/paxctl/default.nix
> @@ -10,7 +10,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    preBuild = ''
> -    sed "s|--owner 0 --group 0||g" -i Makefile
> +    sed -i Makefile \
> +      -e 's|--owner 0 --group 0||g' \
> +      -e '/CC:=gcc/d'

Do we have any use for paxctl/grsecurity at all? We removed the kernel long time ago.
