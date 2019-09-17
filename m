From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Tue, 17 Sep 2019 20:04:08 +0000
Message-ID: <65507.rc325360037@nixpkgs.nixlore.dev>
In-Reply-To: <65507.patch.e886512282c2@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev> <65507.patch.e886512282c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507#discussion_r325360037
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/blobmoji/default.nix b/pkgs/data/fonts/blobmoji/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ cairo ];
> +  nativeBuildInputs = [ cairo pngquant zopfli which pkgconfig imagemagick ]
> +                      ++ (with pythonPackages; [ python fonttools nototools ]);
> +  enableParallelBuilding = true;
> +
> +  postPatch = ''
> +    sed -i 's,^PNGQUANT :=.*,PNGQUANT := ${pngquant}/bin/pngquant,' Makefile

You should be able to use `makeFlags = [ "PNGQUANT=pngquant" ];` instead of patching the file. Hopefully, they will default to this in the future [like upstream Noto did](https://github.com/googlefonts/noto-emoji/blob/833a43d03246a9325e748a2d783006454d76ff66/Makefile#L21).
