From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 19:57:19 +0000
Message-ID: <53300.rc245115559@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245069435@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245069435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245115559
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
> +    inherit (pkgs) stdenv;

Yes it can. It was necessary at some point, but due to refactoring it no longer is, I will remove it.
