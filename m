From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 23 Feb 2020 03:26:51 +0000
Message-ID: <80528.rc382960462@nixpkgs.nixlore.dev>
In-Reply-To: <80528.patch.838fdbb891a3@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.patch.838fdbb891a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r382960462
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -79,9 +79,8 @@ in
>        "-DGPERF_PRG=${gperf}/bin/gperf"
>        "-DLUA_PRG=${neovimLuaEnv.interpreter}"
>      ]
> -    # FIXME: this is verry messy and strange.
> -    ++ optional (!stdenv.isDarwin) "-DLIBLUV_LIBRARY=${lua.pkgs.luv}/lib/lua/${lua.luaversion}/luv.so"
> -    ++ optional (stdenv.isDarwin) "-DLIBLUV_LIBRARY=${lua.pkgs.luv.libluv}/lib/lua/${lua.luaversion}/libluv.dylib"
> +    # TODO: Check if that's needed on darwin

This isn't needed, and fails the build with:
```
make[2]: *** No rule to make target '/nix/store/gml3nvcfnsrb73n12kwndh3rcad5kpfg-luv-1.34.1-1/lib/lua/5.1/libluv.dylib', needed by 'bin/nvim'.  Stop.
```

The build passes without this.
