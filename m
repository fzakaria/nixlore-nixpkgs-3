From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Sat, 27 Apr 2019 06:27:01 +0000
Message-ID: <59919.rc279145166@nixpkgs.nixlore.dev>
In-Reply-To: <59919.patch.7055239b98b9@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev> <59919.patch.7055239b98b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#discussion_r279145166
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
> @@ -22,29 +27,39 @@ stdenv.mkDerivation rec {
> [...]
> -    cat ${./lua-5.3-dso.make} >> src/Makefile
> -    sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
> -  '';
> +  makeFlags = [
> +    "INSTALL_TOP=${placeholder "out"}"
> +    "INSTALL_MAN=${placeholder "out"}/share/man/man1"
> +    "R=${version}"
> +    ''LDFLAGS="-fPIC"''

Maybe add  comment why these quotes are needed (and why CFLAGS cannot be handled like that)?
