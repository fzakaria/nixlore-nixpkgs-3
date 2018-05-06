From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 19:43:08 +0000
Message-ID: <40040.rc186300828@nixpkgs.nixlore.dev>
In-Reply-To: <40040.rc186300667@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev> <40040.rc186300667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#discussion_r186300828
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/4.5/default.nix b/pkgs/development/compilers/gcc/4.5/default.nix
> @@ -256,11 +256,7 @@ stdenv.mkDerivation ({
> [...]
>  
>    # TODO(@Ericson2314): Always pass "--target" and always prefix.
> -  configurePlatforms =
> -    # TODO(@Ericson2314): Figure out what's going wrong with Arm
> -    if buildPlatform == hostPlatform && hostPlatform == targetPlatform && targetPlatform.isAarch32
> -    then []
> -    else [ "build" "host" ] ++ stdenv.lib.optional (targetPlatform != hostPlatform) "target";
> +  configurePlatforms = [ "build" "host" ] ++ stdenv.lib.optional (targetPlatform != hostPlatform) "target";

The only other issue I remember is ld picking a wrong emulation. If this also doesn't solve that we have the means to force it from nix now.
