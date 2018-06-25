From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 18:51:27 +0000
Message-ID: <42060.rc197903729@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc197902639@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc197902639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r197903729
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -117,6 +117,33 @@ let
> [...]
> +     pkgsLocal = lib.mapAttrs (n: localSystem:
> +                              nixpkgsFun { inherit localSystem; })
> +                              lib.systems.examples;
> +
> +     # Used by wine, firefox with debugging version of Flash, ...
> +     pkgsi686Linux = forceSystem "i686-linux" "i386";
> +
> +     callPackage_i686 = if stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux"

Okay to just remove the check? It should be done in another place.
