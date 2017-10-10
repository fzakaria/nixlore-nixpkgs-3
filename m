From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Tue, 10 Oct 2017 12:34:49 +0000
Message-ID: <29954.rc143712867@nixpkgs.nixlore.dev>
In-Reply-To: <29954.patch.acc076d51fb3@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev> <29954.patch.acc076d51fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#discussion_r143712867
X-GitHub-Login: orivej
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

That's a bit confusing, they just meant `--replace "CC= gcc" ""`.
