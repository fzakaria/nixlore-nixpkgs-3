From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 16:09:04 +0000
Message-ID: <51971.rc241806161@nixpkgs.nixlore.dev>
In-Reply-To: <51971.patch.8af5e878ff66@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev> <51971.patch.8af5e878ff66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#discussion_r241806161
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -336,10 +336,6 @@ stdenv.mkDerivation ({
>  
>      echo configureFlags: $configureFlags
>      ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"

I think we can drop the `tee` here too... Are we looking at cabal-configure.log anywhere else?
