From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: Fix packaging.
Date: Mon, 14 Jan 2019 04:18:40 +0000
Message-ID: <53923.rc247382689@nixpkgs.nixlore.dev>
In-Reply-To: <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
References: <53923@nixpkgs.nixlore.dev> <53923.patch.c6ecc653caff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53923#discussion_r247382689
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -34,8 +93,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>  
> -    meta = with lib; {
> -      license = licenses.mit;
> -      maintainers = [ maintainers.jraygauthier ];
> -    };
> +  meta = with lib; {
> +    license = licenses.mit;
> +    maintainers = [ maintainers.jraygauthier maintainers.sdorminey ];

I think you only have to do this if you want to become a maintainer of a package. Up to you.
https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
