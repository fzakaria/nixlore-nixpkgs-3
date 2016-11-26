From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 22:50:33 +0000
Message-ID: <15043.rc89679516@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673303@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89679516
X-GitHub-Login: Ericson2314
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

Done.
