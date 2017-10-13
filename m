From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Fri, 13 Oct 2017 03:54:20 +0000
Message-ID: <29954.rc144461059@nixpkgs.nixlore.dev>
In-Reply-To: <29954.rc143712867@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev> <29954.rc143712867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#discussion_r144461059
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -150,60 +161,77 @@ let
> [...]
> +      repo = "luafilesystem";
> +      rev = "v1_6_2";
>        sha256 = "134azkxw84xp9g5qmzjsmcva629jm7plwcmjxkdzdg05vyd7kig1";
>      };
> -    preConfigure = "substituteInPlace config --replace 'CC= gcc' '';"
> +
> +    preConfigure = ''
> +      substituteInPlace config --replace 'CC= gcc' ''';

Oh yeah that's simpler, good point. I was just mindlessly changing some formatting and wasn't thinking much. :see_no_evil:
