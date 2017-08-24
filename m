From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OpenJK: init at 2017-08-11
Date: Thu, 24 Aug 2017 06:44:28 +0000
Message-ID: <28512.rc134937807@nixpkgs.nixlore.dev>
In-Reply-To: <28512.patch.ff68bcd563d8@nixpkgs.nixlore.dev>
References: <28512@nixpkgs.nixlore.dev> <28512.patch.ff68bcd563d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28512#discussion_r134937807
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
> +    cmakeFlagsArray=("-DCMAKE_INSTALL_PREFIX=$out/opt")

Any reason not to use `"-DCMAKE_INSTALL_PREFIX=$out"` instead?
