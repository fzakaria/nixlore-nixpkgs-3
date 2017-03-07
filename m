From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell/just static executables
Date: Tue, 07 Mar 2017 17:52:34 +0000
Message-ID: <23607.rc104733240@nixpkgs.nixlore.dev>
In-Reply-To: <23607.patch.db23fe1581dc@nixpkgs.nixlore.dev>
References: <23607@nixpkgs.nixlore.dev> <23607.patch.db23fe1581dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23607#discussion_r104733240
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -76,6 +76,14 @@ rec {
> [...]
>    });
>  
> +  # link executables statically against haskell libs to reduce closure size
> +  justStaticExecutables = drv: overrideCabal drv (drv: {
> +    enableSharedExecutables = false;
> +    isLibrary = false;
> +    doHaddock = false;
> +    postFixup = "rm -rf $out/lib $out/nix-support $out/share/doc";

Should we really delete `$out/share/doc` here? What if the package includes manpages or other user-facing documentation? We can probably delete `$out/share/doc/*-ghc-${ghc.version}` though, but since haddocks are disabled, shouldn't that not exist already?
