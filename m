From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: treewide: Always prefix compilers
Date: Tue, 07 Aug 2018 02:00:50 +0000
Message-ID: <44583.rc208078527@nixpkgs.nixlore.dev>
In-Reply-To: <44583.rc208066075@nixpkgs.nixlore.dev>
References: <44583@nixpkgs.nixlore.dev> <44583.rc208066075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44583#discussion_r208078527
X-GitHub-Login: Ericson2314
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

No I don't. But it's part of bootstrapping; that's why I fixed it.
