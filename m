From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: Make sure building doesn't need recursive nix
Date: Mon, 25 Mar 2019 02:20:39 +0000
Message-ID: <58223.rc268471674@nixpkgs.nixlore.dev>
In-Reply-To: <58223.rc268458252@nixpkgs.nixlore.dev>
References: <58223@nixpkgs.nixlore.dev> <58223.rc268458252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58223#discussion_r268471674
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/Makefile b/doc/Makefile
> @@ -78,15 +78,14 @@ manual-full.xml: ${MD_TARGETS} .version functions/library/locations.xml function
> [...]
>  		-E '(import ../lib).version' > .version
>  
> -function_locations := $(shell nix-build --no-out-link ./lib-function-locations.nix)
> -
>  functions/library/locations.xml:
> -	ln -s $(function_locations) ./functions/library/locations.xml
> +	nix-build --no-out-link ./lib-function-locations.nix \
> +		--out-link $@

Good catch!
