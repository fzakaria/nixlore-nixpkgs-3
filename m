From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 23 Feb 2020 11:34:23 +0000
Message-ID: <80528.rc382995843@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc382960637@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc382960637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382995843
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -264,36 +264,58 @@ with super;
> [...]
> +    buildInputs = [ pkgs.libuv ];
> +
> +    nativeBuildInputs = [
> +      pkgs.cmake
> +      super.lua.pkgs.compat53
> +    ]
> +    # TODO: Check if that's needed on darwin
> +    ++ pkgs.lib.optionals pkgs.stdenv.isDarwin [

Fixed in `3025302e5bc130075d3f61527bad4f0013d38345`.
