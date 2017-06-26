From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:25:56 +0000
Message-ID: <26805.rc124069497@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124067185@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124067185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124069497
X-GitHub-Login: Ericson2314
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

@0xABAB I'm not sure what `NIX_@infixSalt@_CC_WRAPPER_EXEC_HOOK` is, but I don't know if it needs to be a store path. It could contain spaces.
