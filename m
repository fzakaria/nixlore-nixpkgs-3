From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 21:19:52 +0000
Message-ID: <80528.rc385377446@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385377446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -99,6 +99,51 @@ with self; {
>  
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> +  luv = pkgs.stdenv.mkDerivation rec {

I'm not sure what do you mean by "indirection". But In any case, what ever complaints you have, ironically _I_ am the person to blame because I wrote the fix for https://github.com/luvit/luv/issues/457 which introduced these new cmake variables :).

I'm mostly perplexed as for what's going on when `luarocks make` runs - that's the real, original source of our issue. It seems to be acting rather differently then just a plain `cmake .. && make`. To my opinion, debugging this and waiting for this behavior to be fixed up there at `luarocks` is going to be hard. Hence It seems to me we are left with 2 options:

- ~~Stay with the current scheme of building this project with `stdenv.mkDerivation` and _somehow_[1] resolve the issue of `nvim-client` not finding `luv`.~~ Impossible - see https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072 .
- Use `buildLuarocksPackage` (so that `nvim-client` will detect `luv` as a dependency) and completely replace / override `luv`'s phases in order to avoid the original error that required this PR.

~~[1]: @teto as the main maintainer of the Lua ecosystem in Nixpkgs, do you have any idea for a workaround to make `nvim-client` find `luv`? It seems related to it's setup-hook but I'm not sure exactly where to look for.~~ Irrelevant, see https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-596111072
