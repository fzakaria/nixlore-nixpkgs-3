From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luasocket: fix non-5.1 builds
Date: Sat, 24 Sep 2016 12:47:22 +0000
Message-ID: <18692.rc80360240@nixpkgs.nixlore.dev>
In-Reply-To: <18692.patch.cdbb0e2fb8fd@nixpkgs.nixlore.dev>
References: <18692@nixpkgs.nixlore.dev> <18692.patch.cdbb0e2fb8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18692#discussion_r80360240
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -197,15 +197,18 @@ let
> [...]
> +        prefix=$out
>        );
>      '';
>  
>      meta = {
>        homepage = "http://w3.impa.br/~diego/software/luasocket/";
> -      hydraPlatforms = stdenv.lib.platforms.linux;
> +      hydraPlatforms = with stdenv.lib.platforms; [darwin linux freebsd illumos];

`with platforms;` is sufficient since `lib` is in scope (see line below).
