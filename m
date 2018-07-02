From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add pkgsCross & pkgsLocal
Date: Mon, 02 Jul 2018 19:34:56 +0000
Message-ID: <42874.rc199599212@nixpkgs.nixlore.dev>
In-Reply-To: <42874.rc199570522@nixpkgs.nixlore.dev>
References: <42874@nixpkgs.nixlore.dev> <42874.rc199570522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42874#discussion_r199599212
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -117,11 +117,17 @@ let
> [...]
> +  # Convenience attributes for instantitating nixpkgs. Each of these
> +  # will instantiate a new version of allPackages. They map example
> +  # attributes to their own thing.
> +  extraPkgs = self: super: {
> +     pkgsCross = lib.mapAttrs (n: crossSystem:
> +                              nixpkgsFun { inherit crossSystem; })
> +                              lib.systems.examples;
> +     pkgsLocal = lib.mapAttrs (n: localSystem:

It is just based on crossSystem vs localSystem. I would like to avoid the confusion but not sure how useful it is with a long name like that. Maybe pkgsLocalSystem & pkgsCrossSystem ?
