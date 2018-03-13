From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Tue, 13 Mar 2018 10:16:43 +0000
Message-ID: <36902.rc174076322@nixpkgs.nixlore.dev>
In-Reply-To: <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev> <36902.patch.7842e5dda598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#discussion_r174076322
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
> @@ -29,19 +37,41 @@ stdenv.mkDerivation rec {
> [...]
> +
> +
> +  postInstall =
> +    (stdenv.lib.optionalString stdenv.isLinux ''
> +          wrapProgram $out/bin/qgis \
> +            --prefix PYTHONPATH : $PYTHONPATH \
> +            --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ openssl ]}
> +          '') ++

Currently evaluation fails as shown by our dear GrahamcOfBorg — strings are concatenated with `+`, not `++`. Once this is fixed I can get ofborg to try building it :)
