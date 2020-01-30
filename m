From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.5.1 -> 10.6.0
Date: Thu, 30 Jan 2020 00:28:42 +0000
Message-ID: <78775.rc372704775@nixpkgs.nixlore.dev>
In-Reply-To: <78775.rc372679705@nixpkgs.nixlore.dev>
References: <78775@nixpkgs.nixlore.dev> <78775.rc372679705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78775#discussion_r372704775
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

I am not able to find the source of dependency on `findutils`. I tried removing it from the `nativeBuildInputs`:
```diff
diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 02f609be526..d96293516aa 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
 
   # Because you compile against Geant4, it's useful to have all the libs you'd
   # want available
-  propagatedBuildInputs = [ clhep expat zlib libGLU libGL xlibsWrapper libXmu findutils ]
+  propagatedBuildInputs = [ clhep expat zlib libGLU libGL xlibsWrapper libXmu ]
     ++ stdenv.lib.optionals enableGDML [ xercesc ]
     ++ stdenv.lib.optionals enableXM [ motif ]
     ++ stdenv.lib.optionals enableQT [ qtbase ]
```
And I don't see any shell hook message:
```
% nix-shell -I nixpkgs=`pwd` -p geant4

[nix-shell:/tmp/pr78775]$ 
```
