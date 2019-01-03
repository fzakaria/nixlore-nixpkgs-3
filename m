From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 20:18:13 +0000
Message-ID: <53300.rc245121014@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245075757@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245075757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245121014
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/builds.nix b/pkgs/games/openra/builds.nix
> @@ -0,0 +1,34 @@
> +pkgs:
> +
> +let
> +  f = import ./common.nix;
> +  common = f (builtins.intersectAttrs (builtins.functionArgs f) pkgs // {

Nope, I tried, but `callPackage` [makes it overridable](https://github.com/NixOS/nixpkgs/blob/c6e043d57c2cc69a1068a5e6e34b385942876d0e/lib/customisation.nix#L112), adding additional attributes to the returned attribute set, causing the argument destructering of `mod.nix` and `engine.nix` to fail due to the additional attribute names.
