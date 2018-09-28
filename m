From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] gmic_krita_qt: Init at 2.3.6
Date: Fri, 28 Sep 2018 11:46:32 +0000
Message-ID: <47442.rc221226526@nixpkgs.nixlore.dev>
In-Reply-To: <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
References: <47442@nixpkgs.nixlore.dev> <47442.patch.b7f2c92d0669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47442#discussion_r221226526
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -51,10 +49,13 @@ in stdenv.mkDerivation rec {
> [...]
> +    cd gmic_qt
> +  '';
> +
> +  preConfigure = ''
>      cp ${gmic_stdlib} gmic/src/gmic_stdlib.h
>  
>      make -C gmic/src CImg.h gmic_stdlib.h
> -    cd gmic_qt

This should stay after build or else you have to do: `make -C ../gmic/src CImg.h gmic_stdlib.h`, which is also possible.
