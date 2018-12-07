From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llpp: 2018-03-02 -> 30
Date: Fri, 07 Dec 2018 00:48:31 +0000
Message-ID: <51313.rc239666241@nixpkgs.nixlore.dev>
In-Reply-To: <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
References: <51313@nixpkgs.nixlore.dev> <51313.patch.3f1e222a8b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51313#discussion_r239666241
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llpp/default.nix b/pkgs/applications/misc/llpp/default.nix
> @@ -1,48 +1,51 @@
> [...]
>    dontStrip = true;
>  
>    configurePhase = ''
> -    sed -i -e 's+ocamlc --version+ocamlc -version+' build.sh
> -    sed -i -e 's+-I \$srcdir/mupdf/include -I \$srcdir/mupdf/thirdparty/freetype/include+-I ${freetype.dev}/include+' build.sh
> -    sed -i -e 's+-lmupdf +-lfreetype -lz -lharfbuzz -ljbig2dec -lopenjp2 -ljpeg -lmupdf +' build.sh
> -    sed -i -e 's+-L\$srcdir/mupdf/build/native ++' build.sh
> +    sed -i -e 's+test -d "$mudir" || die muPDF not found, consult $(dirname $0)/BUILDING++' build.bash

Use sed's `d` command instead of `s`?
