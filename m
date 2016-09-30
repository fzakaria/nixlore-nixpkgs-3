From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: darwin compatibility
Date: Fri, 30 Sep 2016 14:02:56 +0000
Message-ID: <19085.rc81344519@nixpkgs.nixlore.dev>
In-Reply-To: <19085.rc81256469@nixpkgs.nixlore.dev>
References: <19085@nixpkgs.nixlore.dev> <19085.rc81256469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19085#discussion_r81344519
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -30,7 +39,18 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ optional (qtLib != null) [ "-DVTK_USE_QT:BOOL=ON" ]
> +    ++ optional stdenv.isDarwin [ "-DBUILD_TESTING:BOOL=OFF"
> +                                  "-DCMAKE_OSX_SYSROOT="
> +                                  "-DCMAKE_OSX_DEPLOYMENT_TARGET=" ];
> +
> +  doCheck = !stdenv.isDarwin;
> +
> +  patchPhase = stdenv.lib.optionalString stdenv.isDarwin ''

Thanks, that's very good advice.
