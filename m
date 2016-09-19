From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luasocket: fix non-5.1 builds
Date: Mon, 19 Sep 2016 23:04:44 +0000
Message-ID: <18692.rc79508068@nixpkgs.nixlore.dev>
In-Reply-To: <18692.rc79470686@nixpkgs.nixlore.dev>
References: <18692@nixpkgs.nixlore.dev> <18692.rc79470686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18692#discussion_r79508068
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -189,19 +189,23 @@ let
> [...]
> +        LUAPREFIX_macosx=$out
> +      );
> +    '';
> +
>      meta = {
>        homepage = "http://w3.impa.br/~diego/software/luasocket/";
> -      hydraPlatforms = stdenv.lib.platforms.linux;
> +      hydraPlatforms = stdenv.lib.platforms.all;

When to use platforms.all then? This library should build on unixoide platforms as well as windows.
