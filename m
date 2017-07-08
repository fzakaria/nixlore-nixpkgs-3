From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrexlib: 2.7.2 (broken) -> 2.8.0
Date: Sat, 08 Jul 2017 19:34:07 +0000
Message-ID: <27243.rc126288591@nixpkgs.nixlore.dev>
In-Reply-To: <27243.patch.32dec4370167@nixpkgs.nixlore.dev>
References: <27243@nixpkgs.nixlore.dev> <27243.patch.32dec4370167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27243#discussion_r126288591
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -311,24 +311,23 @@ let
> [...]
> +      url = "https://github.com/rrthomas/lrexlib/archive/rel-2-8-0.zip";
> +      sha256 = "1c62ny41b1ih6iddw5qn81gr6dqwfffzdp7q6m8x09zzcdz78zhr";
>      };
>      buildInputs = [ unzip luastdlib pcre luarocks oniguruma gnulib tre glibc ];
>  
>      buildPhase = let
> -      luaVariable = "LUA_PATH=${luastdlib}/share/lua/${lua.luaversion}/?.lua";
> +      luaVariable = "LUA_PATH=\"${luastdlib}/share/lua/${lua.luaversion}/?/init.lua;${luastdlib}/share/lua/${lua.luaversion}/?.lua\"";

Using double single quotes (see nix syntax) would allow you to get rid of the escaping business, which is distracting.
