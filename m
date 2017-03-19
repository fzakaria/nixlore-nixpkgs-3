From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.18.1 -> 2.18.2
Date: Sun, 19 Mar 2017 10:54:12 +0000
Message-ID: <24028.rc106803528@nixpkgs.nixlore.dev>
In-Reply-To: <24028.patch.de0352788e4b@nixpkgs.nixlore.dev>
References: <24028@nixpkgs.nixlore.dev> <24028.patch.de0352788e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24028#discussion_r106803528
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -1,29 +1,35 @@
> [...]
> +  libPath = makeLibraryPath ([ imlib2 curl xorg.libXinerama libjpeg libpng libexif xorg.libX11 ]);
> +
>    postInstall = ''
>      wrapProgram "$out/bin/feh" --prefix PATH : "${libjpeg.bin}/bin" \
> -                               --add-flags '--theme=feh'
> -  '';
> +                               --add-flags '--theme=feh' 
> +    '';

Some stray whitespace here.
