From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune: 2.6.2 -> 2.10.0, use official tarball
Date: Thu, 22 Aug 2019 22:56:24 +0000
Message-ID: <67280.rc316917150@nixpkgs.nixlore.dev>
In-Reply-To: <67280.patch.f0485a852418@nixpkgs.nixlore.dev>
References: <67280@nixpkgs.nixlore.dev> <67280.patch.f0485a852418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67280#discussion_r316917150
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fortune/default.nix b/pkgs/tools/misc/fortune/default.nix
> @@ -1,35 +1,21 @@
> [...]
> -  preConfigure = ''
> -    cp ${srcs.shlomifCommon} cmake/Shlomif_Common.cmake
> -  '';
> -
>    postInstall = ''
> -    mv $out/games/fortune $out/bin/fortune
> -    rm -r $out/games
> +    mv -v $out/games/fortune $out/bin/fortune

I'm seeing the output directories like
```
local
│   └── share
│       └── games
```

Probably shouldn't have the `local`.
