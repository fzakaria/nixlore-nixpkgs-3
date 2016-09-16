From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add .overrideDerivation and .overrideAttrs to packages created with callPackages
Date: Fri, 16 Sep 2016 19:05:12 +0000
Message-ID: <18455.rc79232095@nixpkgs.nixlore.dev>
In-Reply-To: <18455.rc79162042@nixpkgs.nixlore.dev>
References: <18455@nixpkgs.nixlore.dev> <18455.rc79162042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18455#discussion_r79232095
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -106,9 +107,7 @@ rec {
>        auto = builtins.intersectAttrs (builtins.functionArgs f) autoArgs;
>        finalArgs = auto // args;
>        pkgs = f finalArgs;
> -      mkAttrOverridable = name: pkg: pkg // {
> -        override = newArgs: mkAttrOverridable name (f (finalArgs // newArgs)).${name};
> -      };
> +      mkAttrOverridable = name: pkg: makeOverridableGeneric (x: x."${name}") f finalArgs;

my bad, how had I missed that?..
