From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Sat, 17 Mar 2018 14:37:10 +0000
Message-ID: <36902.rc175259858@nixpkgs.nixlore.dev>
In-Reply-To: <36902.rc175256476@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.rc175256476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r175259858
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -29,19 +37,44 @@ stdenv.mkDerivation rec {
> [...]
> -      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ openssl ]}
> -  '';
> +
> +
> +  postInstall =
> +    (stdenv.lib.optionalString stdenv.isLinux ''
> +          wrapProgram $out/bin/qgis \
> +            --prefix PYTHONPATH : $PYTHONPATH \

It was like this before? Was it wrong before?
