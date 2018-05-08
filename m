From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Tue, 08 May 2018 21:43:06 +0000
Message-ID: <40040.rc186876808@nixpkgs.nixlore.dev>
In-Reply-To: <40040.rc186300667@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev> <40040.rc186300667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#discussion_r186876808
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

https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=8f50e6eddb95 is the culprit. Looks like they meant to blacklist odd-end arm vendors, so `unknown` is being caught by mistake.
