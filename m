From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: use GHCJS to build Setup.hs for GHCJS packages
Date: Wed, 08 Mar 2017 08:27:04 +0000
Message-ID: <23614.rc104866089@nixpkgs.nixlore.dev>
In-Reply-To: <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
References: <23614@nixpkgs.nixlore.dev> <23614.patch.b22690d8eccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23614#discussion_r104866089
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -106,22 +106,22 @@ let
>    crossCabalFlagsString =
>      stdenv.lib.optionalString isCross (" " + stdenv.lib.concatStringsSep " " crossCabalFlags);
>  
> -  defaultConfigureFlags = [
> +  defaultConfigureFlags = flatten [

I don't like this change. Having a list of optional strings works just fine, IMHO, and I don't see what we gain by turning that into a list of lists that will be flattened. That feels like an unnecessary complication, and the change is certainly off-topic for this PR, which says it's about improving GHCJS support.
