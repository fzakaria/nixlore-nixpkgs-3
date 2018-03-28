From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Wed, 28 Mar 2018 23:39:01 +0000
Message-ID: <38022.rc177920210@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177920210
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -1,42 +1,48 @@
> [...]
> +    (stdenv.lib.optional withGrass grass) ++ pythonBuildInputs;
>  
> -  # To handle the lack of 'local' RPATH; required, as they call one of
> -  # their built binaries requiring their libs, in the build process.
> -  preBuild = ''
> -    export LD_LIBRARY_PATH=`pwd`/output/lib:${stdenv.lib.makeLibraryPath [ openssl ]}:$LD_LIBRARY_PATH
> -  '';
> +  nativeBuildInputs = [ cmake ];

Please add `ninja` when using `cmake`, it is usually faster than make.
