From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell/just static executables
Date: Tue, 07 Mar 2017 19:23:14 +0000
Message-ID: <23607.rc104755272@nixpkgs.nixlore.dev>
In-Reply-To: <23607.rc104733240@nixpkgs.nixlore.dev>
References: <23607@nixpkgs.nixlore.dev> <23607.rc104733240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23607#discussion_r104755272
X-GitHub-Login: domenkozar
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

@bennofs to be honest, I just used what was already there. I don't know the reasoning behind the doc removal, but we could probably check with existing code what is left behind it that folder isn't deleted. If haddock is removed, I don't see no harm deleting also the whole doc folder.
