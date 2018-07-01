From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: init at 2018-07-01
Date: Sun, 01 Jul 2018 13:56:56 +0000
Message-ID: <42824.rc199350420@nixpkgs.nixlore.dev>
In-Reply-To: <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
References: <42824@nixpkgs.nixlore.dev> <42824.patch.de64c6f296ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42824#discussion_r199350420
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ cmake pkgconfig eigen3_3 zlib libpng
> +                  boost qt5.qtimageformats guile ];
> +
> +  enableParallelBuilding = true;
> +
> +  # Rename "Studio" binary to "libfive-studio" to be more obvious
> +  postFixup = ''
> +    mv "$out/bin/Studio" "$out/bin/libfive-studio"

Wouldn't this confuse people who used it in other package managers? I think either not changing the name at all, or at least symlinking so both names are usable, would be better.
