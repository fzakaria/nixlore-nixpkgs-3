From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 19:01:48 +0000
Message-ID: <32629.rc158353684@nixpkgs.nixlore.dev>
In-Reply-To: <32629.rc158353008@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.rc158353008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158353684
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -45,7 +45,7 @@ let
>        let hlib = haskell.lib;
>            elmRelease = import ./packages/release.nix { inherit (self) callPackage; };
>            elmPkgs' = elmRelease.packages;
> -          elmPkgs = elmPkgs' // {
> +          elmPkgs = lib.mapAttrs (name: value: hlib.disableSharedExecutables value) (elmPkgs' // {

You're right, need to properly override the scope. Couldn't find an easy way to do that without explicitly enumerating all elm packages.
