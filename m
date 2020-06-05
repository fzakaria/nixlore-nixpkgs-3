From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 23:13:52 +0000
Message-ID: <75164.rc436202425@nixpkgs.nixlore.dev>
In-Reply-To: <75164.rc435988745@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.rc435988745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r436202425
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -84,6 +104,7 @@ in
>      ++ optional (stdenv.isDarwin) "-DLIBLUV_LIBRARY=${lua.pkgs.luv.libluv}/lib/lua/${lua.luaversion}/libluv.dylib"
>      ++ optional doCheck "-DBUSTED_PRG=${neovimLuaEnv}/bin/busted"
>      ++ optional (!lua.pkgs.isLuaJIT) "-DPREFER_LUA=ON"
> +    ++ optional devMode "-DLUACHECK_PRG=${neovimLuaEnv}/bin/luacheck"

same as previous mention.
