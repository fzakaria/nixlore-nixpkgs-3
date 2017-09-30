From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 13:20:00 +0000
Message-ID: <29949.rc142006073@nixpkgs.nixlore.dev>
In-Reply-To: <29949.rc142004420@nixpkgs.nixlore.dev>
References: <29949@nixpkgs.nixlore.dev> <29949.rc142004420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949#discussion_r142006073
X-GitHub-Login: richardipsum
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

@orivej I see, noted, it's unclear to me what that means for the patches I have in flight. I would hazard a guess that were this to be fixed it should be done for all lua-packages to maintain consistency?
