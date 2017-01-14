From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:03:05 +0000
Message-ID: <21268.rc96102299@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96102299
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -55,7 +55,18 @@ stageFuns: let
>  
>    # Adds the stdenv to the arguments, and sticks in it the previous stage for
>    # debugging purposes.
> -  folder = stageFun: finalSoFar: let
> +  folder = stageFun: finalSoFar_: let
> +    # Build wrappers are always added to the previous stage, and always
> +    # always added to build packages. That means we need to also extend the

"always always"
