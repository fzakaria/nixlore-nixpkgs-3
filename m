From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHC 8.4: compiler and package fixes
Date: Fri, 19 Jan 2018 10:28:08 +0000
Message-ID: <34023.rc162586524@nixpkgs.nixlore.dev>
In-Reply-To: <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
References: <34023@nixpkgs.nixlore.dev> <34023.patch.8d027c1113ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34023#discussion_r162586524
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.4.x.nix
> @@ -0,0 +1,761 @@
> [...]
> +with haskellLib;
> +
> +self: super: {
> +
> +  # Use the latest LLVM.
> +  inherit (pkgs) llvmPackages;
> +
> +  # Disable GHC 7.11.x core libraries.

This comment makes me suspicious. :-) Did you actually check which core libraries GHC 8.4.x provides and adopt this list accordingly?
