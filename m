From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Wed, 29 Jan 2020 23:03:23 +0000
Message-ID: <78775.rc372679705@nixpkgs.nixlore.dev>
In-Reply-To: <78775.patch.677a52f62ede@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.patch.677a52f62ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r372679705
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

The `propagatedBuildInputs` has quite narrow scope of uses. First thing is that you need to understand that it only works in the nix builds (and nix-shell, which tries to emulate the build environment). So adding `findutils` to `propagatedBuildInputs` will work only in those situations, but not for a program that runs outside of a nix build. This is the reason why we prefer patching and wrapping [1].

Now regarding the throwing all libraries into `propagatedBuildInputs`, this is also not what we usually do. While it is true that some libraries may impose some transitive dependencies on their users, these cases are usually an exception. A typical example would be if a library A is written in C/C++ and contains an unconditional include of a header of a library B, then, for sure, B goes to the `propagatedBuildInputs` of A. Or other example could be if A's build system imposes a requirement to also statically link library B. We actually want to keep `propagatedBuildInputs` as small as possible to ensure that the build environments of the dependant builds are most minimal (performant) and most predictable (easy to track).

[1] see makeWrapper in https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions
