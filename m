From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: add supports, xkdb, and many fixes
Date: Sun, 26 Aug 2018 19:05:52 +0000
Message-ID: <45657.rc212835943@nixpkgs.nixlore.dev>
In-Reply-To: <45657.rc212835337@nixpkgs.nixlore.dev>
References: <45657@nixpkgs.nixlore.dev> <45657.rc212835337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45657#discussion_r212835943
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navit/default.nix b/pkgs/applications/misc/navit/default.nix
> @@ -21,34 +31,54 @@ stdenv.mkDerivation rec {
>      sha256 = "0vg6b6rhsa2cxqj4rbhfhhfss71syhnfa6f1jg2i2d7l88dm5x7d";
>    };
>  
> -  #hardeningDisable = [ "format" ];
> -  NIX_CFLAGS_COMPILE = [ "-I${SDL.dev}/include/SDL" ];
> +  patches = [ ./CMakeLists.txt.patch ];
> +  hardeningDisable = [ "format" ];

i don't understand well and i restore from the original navit since it was not failing.
