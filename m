From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 06:24:29 +0000
Message-ID: <23199.rc103096607@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096312@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103096607
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -194,7 +194,7 @@ stdenv.mkDerivation ({
>      runHook preSetupCompilerEnvironment
>  
>      echo "Build with ${ghc}."
> -    export PATH="${ghc}/bin:$PATH"
> +    export PATH="${if ghc.isGhcjs or false then ghcEnv else ghc}/bin:$PATH"

The [original commit](https://github.com/NixOS/nixpkgs-channels/commit/09c3d04b0e53d65f60569fc01698decff3a657a3) reads "This helps support compiler plugins." @ryantrinkle Could you give a short description of why this is so (and why we would want `ghcEnv` for ghcjs but not native ghc)? I would also suggest putting the rationale as a comment somewhere near this line.
