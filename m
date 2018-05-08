From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geant4: v10.0.2 -> v10.4.1, define datasets seperately, add dependencies for enableInventor
Date: Tue, 08 May 2018 16:02:10 +0000
Message-ID: <39514.rc186780810@nixpkgs.nixlore.dev>
In-Reply-To: <39514.patch.024efc950923@nixpkgs.nixlore.dev>
References: <39514@nixpkgs.nixlore.dev> <39514.patch.024efc950923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39514#discussion_r186780810
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
> @@ -76,15 +69,18 @@ let
> [...]
> -
>        enableParallelBuilding = true;
>        buildInputs = [ cmake clhep expat zlib xercesc qt motif libGLU_combined xlibsWrapper libXmu ];
> -      propagatedBuildInputs = [ g4data clhep expat zlib xercesc qt motif libGLU_combined xlibsWrapper libXmu ];
> +      propagatedBuildInputs = [ clhep expat zlib xercesc qt motif libGLU_combined xlibsWrapper libXmu ];
>  
> -      setupHook = ./setup-hook.sh;
> +      setupHook = writeTextFile {

ditto
