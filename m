From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Subset of `Lua: convert some more packages`
Date: Thu, 07 Mar 2019 10:35:47 +0000
Message-ID: <57015.rc263324433@nixpkgs.nixlore.dev>
In-Reply-To: <57015.patch.246e354e1f35@nixpkgs.nixlore.dev>
References: <57015@nixpkgs.nixlore.dev> <57015.patch.246e354e1f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57015#discussion_r263324433
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -55,4 +55,17 @@ with super;
> [...]
>    });
> +
> +  luuid = super.luuid.override({
> +    buildInputs = [ pkgs.libuuid ];
> +    extraConfig = ''
> +      variables = {
> +        LIBUUID_INCDIR="${pkgs.lib.getDev pkgs.libuuid}/include";
> +        LIBUUID_LIBDIR="${pkgs.lib.getLib pkgs.libuuid}/lib";

luarocks seems a bit broken because it did not add `LIBUUID_INCDIR` correctly to `CFLAGS` and I had to add it to buildInputs as well.
