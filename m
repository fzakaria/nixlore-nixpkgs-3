From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 08:28:10 +0000
Message-ID: <38022.rc177985113@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc177920084@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc177920084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177985113
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -1,42 +1,48 @@
> [...]
> -    sha256 = "1nxwl5lwibbiz9v3qaw3px7iyxg113zr4j8d99yj07mhk2ap082y";
> -  };
> -
> -  cmakeFlags = stdenv.lib.optional withGrass "-DGRASS_PREFIX7=${grass}/${grass.name}";
> +  # Build processes depend on the built libraries. Extend
> +  # LD_LIBRARY_PATH as required.
> +  preConfigure = ''
> +    export LD_LIBRARY_PATH=`pwd`/build/output/lib:${stdenv.lib.makeLibraryPath [ openssl ]}$LD_LIBRARY_PATH

Apparently the `preConfigure` section is not required any more.
