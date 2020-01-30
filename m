From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Thu, 30 Jan 2020 18:18:16 +0000
Message-ID: <78775.rc373112514@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc372679705@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc372679705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r373112514
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -64,7 +69,10 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>    nativeBuildInputs =  [ cmake ];
> -  buildInputs = [ clhep expat zlib libGLU libGL xlibsWrapper libXmu ]
> +
> +  # Because you compile against Geant4, it's useful to have all the libs you'd
> +  # want available
> +  propagatedBuildInputs = [ clhep expat zlib libGLU libGL xlibsWrapper libXmu findutils ]

Ok, let's talk about `propagatedBuildInputs`

I did some digging.

When you use the Geant4Config.cmake file (to compile *against* Geant4) it searches for the following packages using find_dependency (depending on configuration), clhep, expat, zlib, xercesc, vecgeom, freetype, hdf5, x11, Qt5foo, opengl, motif, (xquartzgl apple only).

so I'll place just the ones matching those in propagatedBuildInputs, and the rest in buildInputs.
