From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Thu, 30 Jan 2020 15:10:47 +0000
Message-ID: <78775.rc373006061@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc372679705@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc372679705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r373006061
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

I apologize.  That was quite sloppy on my part.  I did see the shell hook message, but only with overriding `enableQt = true`, and it seems to come from a different package.
