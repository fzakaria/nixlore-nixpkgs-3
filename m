From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:39:56 +0000
Message-ID: <33903.rc161688281@nixpkgs.nixlore.dev>
In-Reply-To: <33903.r89015035@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.r89015035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161688281
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/cjson/default.nix b/pkgs/development/lua-modules/cjson/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      sed -i "s|/usr/local|$out|" Makefile
> +    '';
> +    makeFlags = [ "VERBOSE=1" "LUA_VERSION=${lua.luaversion}" ];
> +    postInstall = ''
> +      rm -rf $out/share/lua/${lua.luaversion}/cjson/tests
> +    '';
> +
> +

Spurious empty line.
