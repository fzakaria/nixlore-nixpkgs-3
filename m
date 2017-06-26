From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:23:13 +0000
Message-ID: <26805.rc124068872@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124068872
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
> @@ -85,16 +85,16 @@ fi
>  
>  
>  # Add the flags for the GNAT compiler proper.
> -extraAfter=($NIX_GNATFLAGS_COMPILE)
> +extraAfter=($NIX_@infixSalt@_GNATFLAGS_COMPILE)
>  extraBefore=()
>  
>  if [ "`basename $0`x" = "gnatmakex" ]; then

Do not use ``, but instead use $().
