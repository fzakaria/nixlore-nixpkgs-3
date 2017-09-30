From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update Boost to 1.65 and make it default
Date: Sat, 30 Sep 2017 04:53:54 +0000
Message-ID: <29814.rc141998077@nixpkgs.nixlore.dev>
In-Reply-To: <29814.patch.e2a7f508fc2e@nixpkgs.nixlore.dev>
References: <29814@nixpkgs.nixlore.dev> <29814.patch.e2a7f508fc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29814#discussion_r141998077
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,20 +1,20 @@
> [...]
>    ginVer = "1.5";
>    gwtVer = "2.7.0";
>  in
>  stdenv.mkDerivation rec {
>    name = "RStudio-${version}";
>  
> -  buildInputs = [ cmake boost163 zlib openssl R qt5.full qt5.qtwebkit qt5.qtwebchannel libuuid unzip ant jdk makeWrapper pandoc ];
> +  buildInputs = [ cmake boost zlib openssl R qt5.full qt5.qtwebkit qt5.qtwebchannel libuuid unzip ant jdk makeWrapper pandoc ];

You want to clean up the nativeBuildInputs while at it?
