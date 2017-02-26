From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Sun, 26 Feb 2017 06:09:51 +0000
Message-ID: <23199.rc103096393@nixpkgs.nixlore.dev>
In-Reply-To: <23199.patch.bf3cce945b79@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.patch.bf3cce945b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103096393
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -102,6 +107,9 @@ buildEnv {
>      done
>  
>      ${lib.optionalString hasLibraries "$out/bin/${ghcCommand}-pkg recache"}
> +    ${lib.optionalString (isGhcjs && ghcLibdir != null) ''
> +      mv '${libDir}/ghc_libdir_override' '${libDir}/ghc_libdir'

While I'm still not sure what we're trying to accomplish here: is there any reason not to inline the `echo '${ghcLibdir}' > '${libDir}/ghc_libdir_override'` here, instead of putting `ghc_libdir_override` in the symlink forest and then `mv`ing it over?
