From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 15:38:27 +0000
Message-ID: <15043.rc89673303@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.4751d9e5ad12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673303
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -80,10 +80,9 @@ let
>        ((config.packageOverrides or (super: {})) super);
>  
>    # The complete chain of package set builders, applied from top to bottom
> -  toFix = lib.foldl' (lib.flip lib.extends) (self: {}) [
> +  toFix = lib.foldl' (lib.flip lib.extends) (self: stdenvDefault) [

I would prefer if you will move the stdenvDefault to be one of the stages instead of the base, even if this means ignoring all the unused arguments.
