From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build for gimp-with-plugins against exiv2 0.27.1
Date: Thu, 15 Aug 2019 12:36:08 +0000
Message-ID: <64607.rc314288159@nixpkgs.nixlore.dev>
In-Reply-To: <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
References: <64607@nixpkgs.nixlore.dev> <64607.patch.38b057f6ca65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64607#discussion_r314288159
X-GitHub-Login: ajs124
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

Shouldn't `autoreconfHook` be able to do this?
