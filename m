From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 20 Mar 2018 15:20:21 +0000
Message-ID: <36902.rc175807233@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175807233
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -29,19 +37,44 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> +
> +
> +  postInstall =
> +    (stdenv.lib.optionalString stdenv.isLinux ''
> +          wrapProgram $out/bin/qgis \
> +            --set PYTHONPATH $PYTHONPATH \
> +            --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ openssl ]}

While it already existed, this is really ugly. We should aim at patching references over using LD_LIBRARY_PATH
