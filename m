From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 06:03:20 +0000
Message-ID: <23199.rc103096312@nixpkgs.nixlore.dev>
In-Reply-To: <23199.patch.bf3cce945b79@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.patch.bf3cce945b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103096312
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

What is the intent of this change? What is now on `PATH` that otherwise wouldn't?
