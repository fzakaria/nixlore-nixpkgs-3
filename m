From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 13:32:33 +0000
Message-ID: <53300.rc245478064@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245477461@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245477461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245478064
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

I have gotten different feedback in the past, that it is better to keep those in a let, instead of making them part of the derivation attributes, and if so then you do not gain anything (putting `version = engine.version` in a let, that is). So this is a bit of contradictory feedback to me, could you give any good arguments as to why I should ignore my previous feedback over yours?
