From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: add --silent to suppress activation script output
Date: Tue, 13 Aug 2019 21:48:34 +0000
Message-ID: <66588.rc313628075@nixpkgs.nixlore.dev>
In-Reply-To: <66588.rc313626996@nixpkgs.nixlore.dev>
References: <66588@nixpkgs.nixlore.dev> <66588.rc313626996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66588#discussion_r313628075
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -32,9 +33,12 @@ while [ "$#" -gt 0 ]; do
>              exit 1
>              ;;
>          --command|-c)
> -            command=($system/sw/bin/bash "-c" "$1")
> +            command=("$system/sw/bin/bash" "-c" "$1")
>              shift 1
>              ;;
> +	--silent)

Sure thing. I thought you were going to do this on GitHub.
