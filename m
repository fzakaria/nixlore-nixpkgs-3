From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mudlet: 3.0.0-delta -> 4.0.3 (fixes broken package)
Date: Fri, 06 Sep 2019 11:59:33 +0000
Message-ID: <68158.rc321701277@nixpkgs.nixlore.dev>
In-Reply-To: <68158.rc321576860@nixpkgs.nixlore.dev>
References: <68158@nixpkgs.nixlore.dev> <68158.rc321576860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68158#discussion_r321701277
X-GitHub-Login: pstn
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

Scratch that. Got it working by overwriting the lua version in `all-packages.nix`.
