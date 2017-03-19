From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.18.1 -> 2.18.2
Date: Sun, 19 Mar 2017 10:54:46 +0000
Message-ID: <24028.rc106803542@nixpkgs.nixlore.dev>
In-Reply-To: <24028.patch.de0352788e4b@nixpkgs.nixlore.dev>
References: <24028@nixpkgs.nixlore.dev> <24028.patch.de0352788e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24028#discussion_r106803542
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
> @@ -1,29 +1,35 @@
> [...]
>  
>    buildInputs = [ xorg.libX11 xorg.libXinerama imlib2 libjpeg libpng curl libexif ];
>  
>    preBuild = ''
>      makeFlags="PREFIX=$out exif=1"
>    '';
>  
> +  libPath = makeLibraryPath ([ imlib2 curl xorg.libXinerama libjpeg libpng libexif xorg.libX11 ]);

I don't think the parentheses do anything here. Should work fine without them.
