From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 14:27:57 +0000
Message-ID: <53300.rc245479188@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245477461@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245477461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245479188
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

Ah, I did not know about this change. I just checked and see that it is not in my checkout of `nixos-18.09` yet, but since I doubt this PR will be back ported, what do you suggest, should I still include a `name` attribute explicitly?
