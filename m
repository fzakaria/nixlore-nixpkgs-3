From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:50:36 +0000
Message-ID: <26805.rc124075186@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124067185@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124067185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124075186
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -169,8 +169,8 @@ if [ -n "$NIX_DEBUG" ]; then
> [...]
>  
> -if [ -n "$NIX_CC_WRAPPER_EXEC_HOOK" ]; then
> -    source "$NIX_CC_WRAPPER_EXEC_HOOK"
> +if [ -n "$NIX_@infixSalt@_CC_WRAPPER_EXEC_HOOK" ]; then
> +    source "$NIX_@infixSalt@_CC_WRAPPER_EXEC_HOOK"
>  fi
>  
>  PATH="$path_backup"

I probably misguided you a couple of times by clicking the general area as to where the problem was. I meant.  `PATH="$path_backup"`
