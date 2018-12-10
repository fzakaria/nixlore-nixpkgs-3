From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llpp: 2018-03-02 -> 30
Date: Mon, 10 Dec 2018 04:53:47 +0000
Message-ID: <51313.rc240084182@nixpkgs.nixlore.dev>
In-Reply-To: <51313.rc239774463@nixpkgs.nixlore.dev>
References: <51313@nixpkgs.nixlore.dev> <51313.rc239774463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51313#discussion_r240084182
X-GitHub-Login: Enzime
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

Updated 👍
