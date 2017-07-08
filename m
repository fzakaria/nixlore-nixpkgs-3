From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrexlib: 2.7.2 (broken) -> 2.8.0
Date: Sat, 08 Jul 2017 21:59:49 +0000
Message-ID: <27243.rc126290982@nixpkgs.nixlore.dev>
In-Reply-To: <27243.patch.32dec4370167@nixpkgs.nixlore.dev>
References: <27243@nixpkgs.nixlore.dev> <27243.patch.32dec4370167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27243#discussion_r126290982
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -311,24 +311,23 @@ let
> [...]
>      };
>      buildInputs = [ unzip luastdlib pcre luarocks oniguruma gnulib tre glibc ];
>  
>      buildPhase = let
> -      luaVariable = "LUA_PATH=${luastdlib}/share/lua/${lua.luaversion}/?.lua";
> +      luaVariable = ''LUA_PATH="${luastdlib}/share/lua/${lua.luaversion}/?/init.lua;${luastdlib}/share/lua/${lua.luaversion}/?.lua"'';
>  
>        pcreVariable = "PCRE_DIR=${pcre.dev}";

The reason this isn't building the rex_pcre.so seems to be due to this depending on pcre.dev, which doesn't contain the lib needed, I will rework this.
