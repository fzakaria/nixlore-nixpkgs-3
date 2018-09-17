From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.shellFor: Fix ghc calls
Date: Mon, 17 Sep 2018 20:47:56 +0000
Message-ID: <46453.rc218221916@nixpkgs.nixlore.dev>
In-Reply-To: <46453.rc218220932@nixpkgs.nixlore.dev>
References: <46453@nixpkgs.nixlore.dev> <46453.rc218220932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46453#discussion_r218221916
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -214,276 +210,275 @@ let
>      fi
>    '';
>  
> -in
> -
> -assert allPkgconfigDepends != [] -> pkgconfig != null;
> -
> -stdenv.mkDerivation ({

Maybe we can just do `fix (drv: stdenv.mkDerivation ({` and add a paren at the end?
