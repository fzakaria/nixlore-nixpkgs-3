From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 3.0.0-delta -> 4.0.3 (fixes broken package)
Date: Fri, 06 Sep 2019 05:03:11 +0000
Message-ID: <68158.rc321576860@nixpkgs.nixlore.dev>
In-Reply-To: <68158.patch.776d735f28b9@nixpkgs.nixlore.dev>
References: <68158@nixpkgs.nixlore.dev> <68158.patch.776d735f28b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68158#discussion_r321576860
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
> @@ -1,46 +1,72 @@
> [...]
> -    makeWrapper $out/mudlet $out/bin/mudlet \
> -      --set LUA_CPATH "${luaFileSystemPath};${luaZipPath};${lrexlibPath};${luasqlitePath}" \
> +    mkdir -pv $out/share/pixmaps
> +    cp -r ../mudlet.png $out/share/pixmaps/
> +
> +    makeQtWrapper $out/mudlet $out/bin/mudlet \
> +      --set LUA_CPATH "${luaFileSystemPath};${luaZipPath};${lrexlibPath};${luasqlitePath};${luayajlPath};${luaUtf8Path}" \
> +      --prefix LUA_PATH : "$NIX_LUA_PATH" \

have you tried using an environment  instead? `luaEnv = lua.withPackages(p: [luaFileSystemPath ...])`. Will make the path simpler and indenpendant of the lua version, like one could override with lua52 and still have the paths valid instead of `luaUtf8Path = "${luautf8}/lib/lua/5.1/?.so";`
