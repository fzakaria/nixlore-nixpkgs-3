From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrexlib: 2.7.2 (broken) -> 2.8.0
Date: Sat, 08 Jul 2017 22:06:33 +0000
Message-ID: <27243.rc126291071@nixpkgs.nixlore.dev>
In-Reply-To: <27243.rc126290982@nixpkgs.nixlore.dev>
References: <27243@nixpkgs.nixlore.dev> <27243.rc126290982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27243#discussion_r126291071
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

Yeah, this needs to use both pcre.dev for the header files, and pcre.out for the shared object, I'll push this fix shortly.
