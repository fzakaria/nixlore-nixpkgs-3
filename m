From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the problem of kiwisolver not compling in macOS
Date: Fri, 15 Jun 2018 21:33:23 +0000
Message-ID: <42074.rc195866881@nixpkgs.nixlore.dev>
In-Reply-To: <42074.patch.dd7af301b45e@nixpkgs.nixlore.dev>
References: <42074@nixpkgs.nixlore.dev> <42074.patch.dd7af301b45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42074#discussion_r195866881
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiwisolver/default.nix b/pkgs/development/python-modules/kiwisolver/default.nix
> @@ -11,7 +13,9 @@ buildPythonPackage rec {
>      inherit pname version;
>      sha256 = "ce3be5d520b4d2c3e5eeb4cd2ef62b9b9ab8ac6b6fedbaa0e39cdb6f50644278";
>    };
> -
> +  
> +  NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";

I'll have to look into why this doesn't work by default, thought we fixed that. We shouldn't have to fix this in every python package that uses c++.
