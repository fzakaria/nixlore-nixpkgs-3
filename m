From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 15:38:47 +0000
Message-ID: <53300.rc245480748@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245477461@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245477461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245480748
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/engine.nix b/pkgs/games/openra/engine.nix
> @@ -0,0 +1,39 @@
> [...]
> +, wrapLaunchGame
> +, engine
> +}:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation (recursiveUpdate packageAttrs {
> +  name = "${engine.name}-${engine.version}";

Adding `name` should not hurt, so I have just added it explicitly as well.
