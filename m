From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Mon, 09 Oct 2017 16:51:45 +0000
Message-ID: <29954.rc143522886@nixpkgs.nixlore.dev>
In-Reply-To: <29954.rc143519703@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev> <29954.rc143519703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#discussion_r143522886
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -213,15 +241,24 @@ let
> [...]
>      name = "lua-iconv-${version}";
>      version = "7";
> +
>      src = fetchFromGitHub {
>        owner = "ittner";
>        repo = "lua-iconv";
> -      rev = "e8d34024a6b185a759733915f116cc5588550261";
> +      rev = name;

No need to revert, I'm the newcomer here :smile:
I was just curious, thanks for explaining.
