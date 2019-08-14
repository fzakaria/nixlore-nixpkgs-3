From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Wed, 14 Aug 2019 13:04:33 +0000
Message-ID: <65029.rc313861970@nixpkgs.nixlore.dev>
In-Reply-To: <65029.rc305140060@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev> <65029.rc305140060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#discussion_r313861970
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -1,38 +1,28 @@
> [...]
> -  configureFlags =
> -    stdenv.lib.optionals linkStatic [ "--enable-static" "--disable-shared" ];
> +  postInstall = ''
> +    moveToOutput bin $bin
> +    ln -s libbz2.so.1.0 libbz2.so.1
> +    ln -s libbz2.so.1   libbz2.so
> +    mv libbz2.so* $out/lib
> +    rm $out/lib/libbz2.a

Well, the static library wasn't available before, so I tried to keep it the same.

Plus, I'm not sure why we would _want_ anything linked statically - we normally avoid it AFAIK, and since nothing is doing that currently, it seems odd to go to the extra effort to enable something we would discourage in the first place.
