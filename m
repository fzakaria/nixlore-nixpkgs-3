From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Thu, 30 Jan 2020 18:41:43 +0000
Message-ID: <78775.rc373124271@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc372679705@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc372679705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r373124271
X-GitHub-Login: veprbl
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

I must say I'm surprised by what they do in their configuration file. Usually, those are supposed to hold the hardcoded values. Instead, they lookup bunch of dependencies, which, I guess, supposed to be used by the caller. This is strange.
