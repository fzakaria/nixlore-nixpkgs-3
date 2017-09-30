From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 12:47:01 +0000
Message-ID: <29949.rc142005522@nixpkgs.nixlore.dev>
In-Reply-To: <29949.rc142004420@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.rc142004420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142005522
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -215,6 +215,30 @@ let
> [...]
> +      description = "Lua bindings for POSIX iconv";
> +      maintainers = [ maintainers.richardipsum ];
> +    };
> +    preBuild = ''
> +      makeFlagsArray=(
> +        INSTALL_PATH="$out/lib/lua/${lua.luaversion}"
> +      );
> +    '';

Yeah, buildLuaPackage does not accommodate `makeFlags`… You may use this instead:
`installFlags = [ "INSTALL_PATH=$(out)/lib/lua/${lua.luaversion}" ];`
