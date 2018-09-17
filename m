From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 19:43:21 +0000
Message-ID: <46453.rc218201342@nixpkgs.nixlore.dev>
In-Reply-To: <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.patch.51267d3982dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218201342
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -210,266 +210,275 @@ let
> [...]
> -// optionalAttrs (postInstall != "")    { inherit postInstall; }
> -// optionalAttrs (preFixup != "")       { inherit preFixup; }
> -// optionalAttrs (postFixup != "")      { inherit postFixup; }
> -// optionalAttrs (dontStrip)            { inherit dontStrip; }
> -// optionalAttrs (hardeningDisable != []) { inherit hardeningDisable; }
> -// optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
> -)
> +  }

Recommended to hide whitespace changes (Click on Diff settings above).

I don't see any other way than this to add `.env` to passthru. Because it itself depends on the thing.
