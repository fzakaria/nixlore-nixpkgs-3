From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OpenJK: init at 2017-08-11
Date: Wed, 23 Aug 2017 23:05:47 +0000
Message-ID: <28512.rc134892709@nixpkgs.nixlore.dev>
In-Reply-To: <28512.patch.ff68bcd563d8@nixpkgs.nixlore.dev>
References: <28512@nixpkgs.nixlore.dev> <28512.patch.ff68bcd563d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28512#discussion_r134892709
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openjk/default.nix b/pkgs/games/openjk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dontAddPrefix = true;
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ makeWrapper cmake ];
> +  buildInputs = [ libjpeg zlib libpng mesa_noglu SDL2 ];
> +
> +  preConfigure = ''
> +    cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out/opt"

this should be `cmakeFlagsArray` in bash.
