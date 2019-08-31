From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sat, 31 Aug 2019 04:55:05 +0000
Message-ID: <67809.rc319711539@nixpkgs.nixlore.dev>
In-Reply-To: <67809.patch.a41af6a27b0b@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev> <67809.patch.a41af6a27b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#discussion_r319711539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/wrapper.nix b/pkgs/applications/graphics/gimp/wrapper.nix
> @@ -1,7 +1,7 @@
>  { stdenv, lib, symlinkJoin, gimp, makeWrapper, gimpPlugins, gnome3, plugins ? null}:
>  
>  let
> -allPlugins = lib.filter (pkg: builtins.isAttrs pkg && pkg.type == "derivation" && !pkg.meta.broken or false) (lib.attrValues gimpPlugins);
> +allPlugins = lib.filter (pkg: lib.isDerivation pkg && !pkg.meta.broken or false) (lib.attrValues gimpPlugins);

This change is necessary because `gimpPlugins` was `makeOverride`'d, meaning it has a `.override`, which previously was a function, but now is a functor attrset (but without a `.type`), which this function wasn't able to handle before. The `lib.isDerivation` function properly checks for that.
