From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Mon, 08 Oct 2018 14:00:31 +0000
Message-ID: <35213.rc223374095@nixpkgs.nixlore.dev>
In-Reply-To: <35213.patch.8fb27604fbcd@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev> <35213.patch.8fb27604fbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#discussion_r223374095
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -47,48 +50,45 @@ stdenv.mkDerivation {
> [...]
> -    "LAPACK="
> -  ];
> -
>    NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin " -DNTIMER";
>  
> -  postInstall = ''
> -    # Build and install shared library
> +  buildPhase = ''

Please invoke the pre- and post-phase hooks in a custom phase, i.e.
```.nix
{
buildPhase = ''
  runHook preBuild

  # ...

  runHook postBuild
'';
}
```
Other packages' setup hooks can add steps to the pre- and post-phase hooks which will not run otherwise. The same comment applies to `installPhase` below.
