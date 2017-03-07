From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell/just static executables
Date: Tue, 07 Mar 2017 22:37:01 +0000
Message-ID: <23607.rc104798991@nixpkgs.nixlore.dev>
In-Reply-To: <23607.rc104733240@nixpkgs.nixlore.dev>
References: <23607@nixpkgs.nixlore.dev> <23607.rc104733240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23607#discussion_r104798991
X-GitHub-Login: LnL7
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

Don't manpages end up in `$out/share/man`? I wouldn't think there's anything important in doc for an executable.
