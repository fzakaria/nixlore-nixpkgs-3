From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microwindows: init at unstable-2019-05-20
Date: Sun, 01 Sep 2019 19:21:07 +0000
Message-ID: <61837.rc319771912@nixpkgs.nixlore.dev>
In-Reply-To: <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
References: <61837@nixpkgs.nixlore.dev> <61837.patch.890916d817c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61837#discussion_r319771912
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/microwindows/default.nix b/pkgs/servers/microwindows/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  patchPhase = ''
> +    cp Configs/config.linux-X11 config
> +    # canceled failing demo
> +    substituteInPlace demos/nuklear/Makefile --replace "all:" "#all:" 
> +  '';
> +
> +  nativeBuildInputs = [ automake ];
> +  buildInputs = [ libpng libjpeg freetype libX11 libXext yacc flex zlib ];

Both `yacc` and `flex` belong in `nativeBuildInputs`.
