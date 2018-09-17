From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 20:52:11 +0000
Message-ID: <46453.rc218223349@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218221579@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218221579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218223349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -214,276 +210,275 @@ let
> [...]
> +    // optionalAttrs (dontStrip)            { inherit dontStrip; }
> +    // optionalAttrs (hardeningDisable != []) { inherit hardeningDisable; }
> +    // optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
> +    );
> +in
> +  drv // {
> +    env = buildHaskellPackages.shellFor {
> +      packages = p: [ drv ];

Oh yeah good point, will remove
