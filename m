From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Mon, 07 May 2018 19:43:54 +0000
Message-ID: <40040.rc186527812@nixpkgs.nixlore.dev>
In-Reply-To: <40040.rc186300667@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev> <40040.rc186300667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#discussion_r186527812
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

I know on cross this was definitely helps: the `xxx-unknown-linux-yyy` where `yyy` was not `gnu` usually broke it before https://git.savannah.gnu.org/cgit/config.git/commit/?id=50a0413a5ba9684aa9247444c60a5cea47c4435d

If you can test that would still be a big help, thanks! Even if I do need to fix the emulation after, it's probably easier to reproduce than dredge up the old build failure.
