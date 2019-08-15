From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Thu, 15 Aug 2019 12:40:34 +0000
Message-ID: <64607.rc314289631@nixpkgs.nixlore.dev>
In-Reply-To: <64607.rc314288159@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.rc314288159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r314289631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ufraw/default.nix b/pkgs/applications/graphics/ufraw/default.nix
> @@ -1,38 +1,72 @@
> [...]
> +    lcms2
> +    lensfun
> +    libjpeg
> +    libtiff
> +    zlib
>    ] ++ stdenv.lib.optional withGimpPlugin gimp;
>  
> +  preConfigure = "./autogen.sh";

Possibly. There does not seem to be anything special in the file: https://github.com/sergiomb2/ufraw/blob/c65b4237dcb430fb274e4778afaf5df9a18e04e6/autogen.sh#L10-L13, so I would expect `autoreconf` to deal with it.
