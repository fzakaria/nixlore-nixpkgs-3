From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llpp: 2018-03-02 -> 30
Date: Fri, 07 Dec 2018 11:18:49 +0000
Message-ID: <51313.rc239774463@nixpkgs.nixlore.dev>
In-Reply-To: <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
References: <51313@nixpkgs.nixlore.dev> <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51313#discussion_r239774463
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llpp/default.nix b/pkgs/applications/misc/llpp/default.nix
> @@ -1,48 +1,51 @@
> [...]
> -    sed -i -e 's+-L\$srcdir/mupdf/build/native ++' build.sh
> +    sed -i -e '/test -d "$mudir" || die muPDF not found, consult $(dirname $0)\/BUILDING/d' build.bash
> +    sed -i -e 's+-I $mudir/include -I $mudir/thirdparty/freetype/include+-I ${freetype.dev}/include+' build.bash
> +    sed -i -e '/isfresh "$mulibs"/,+3d' build.bash
> +    # TODO: remove after v31 comes out
> +    sed -i -e 's+4.07.0+4.07.1+' build.bash
> +    sed -i -e '/ver=/c\ver=v${version}' build.bash
> +    sed -i -e 's+-L$mudir/build/$mbt -lmupdf -lmupdf-third +-lmupdf -lfreetype +' build.bash

Can you make this a patch?

This is an example to interpolate dynamic variables:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/click/default.nix#L12

Apart from that, you could try to avoid the freetype patch by symlinking freetype.dev directory to `mudir/thirdparty/freetype` and adding `-lfreetype` to the `NIX_CFLAGS_COMPILE` environment variable.
