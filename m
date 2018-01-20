From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadpixi-sam: fix on Darwin, bump
Date: Sat, 20 Jan 2018 19:59:39 +0000
Message-ID: <34035.rc162791992@nixpkgs.nixlore.dev>
In-Reply-To: <34035.patch.6892838da010@nixpkgs.nixlore.dev>
References: <34035@nixpkgs.nixlore.dev> <34035.patch.6892838da010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34035#discussion_r162791992
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/deadpixi-sam/default.nix b/pkgs/applications/editors/deadpixi-sam/default.nix
> @@ -1,25 +1,29 @@
> [...]
> +  };
>  
>    postPatch = ''
>      substituteInPlace config.mk.def \
>        --replace "/usr/include/freetype2" "${freetype.dev}/include/freetype2"
> +  '' + stdenv.lib.optionalString stdenv.cc.isClang ''
> +    substituteInPlace config.mk.def \
> +      --replace gcc clang

you can use `cc` or `$CC` here, that works in all platforms.
